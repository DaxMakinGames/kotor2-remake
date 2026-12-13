@tool
class_name KotorModChecker
extends RefCounted
## Looks a mod over before it's shared, and for players on the Mods screen: its mod.json, the files it names, the hooks
## its main.gd asks for, its conversation patches against the game's conversations, and its rule Resources. Each
## finding is {"level": "error" (it won't work), "warning" (it may not do what's meant), "text"} in plain words.
## Works on a folder or a .zip's contents, through [read] (relative path -> bytes) and [list] (relative folder ->
## file names), so the game reads a zip without mounting it and the editor reads res://mods/<id>/ as it is.
##   KotorModChecker.check_folder("res://mods/my_mod")

const KNOWN_FIELDS := ["id", "name", "version", "author", "description", "api", "entry", "load_after", "load_before",
		"conflicts", "replaces", "requires", "textures", "models", "sounds", "conversations", "conversation_patches",
		"theme", "level_settings", "rule_overrides", "levels", "items", "default_on", "needs_restart", "icon", "pictures",
		"links", "changelog", "tags", "companions"]
const FOLDER_FIELDS := ["textures", "models", "sounds", "conversations", "conversation_patches", "level_settings", "rule_overrides", "levels"]
const FILE_FIELDS := ["theme", "icon", "changelog"]
const DIALOGUE_DIR := "res://import/kotor/dialogue/"
const HOOK_CALL := "\\b(hook|on)\\(\\s*&?\"([a-z_0-9]+)\""
const ID_RULE := "^[a-z0-9_]+$"


static func check_folder(folder: String) -> Array[Dictionary]:
	var read := func(rel: String) -> PackedByteArray:
		var path := folder.path_join(rel)
		return FileAccess.get_file_as_bytes(path) if FileAccess.file_exists(path) else PackedByteArray()
	var list := func(rel: String) -> PackedStringArray:
		var path := folder.path_join(rel)
		if not DirAccess.dir_exists_absolute(path):
			return PackedStringArray()
		var out := PackedStringArray()
		for f: String in DirAccess.get_files_at(path):
			if not f.ends_with(".import") and not f.ends_with(".uid"):
				out.append(f.trim_suffix(".remap"))
		for d: String in DirAccess.get_directories_at(path):
			out.append(d + "/")              # a folder in it (a mod's levels are folders)
		return out
	return check(read, list, folder if folder.begins_with("res://") else "")


## [read] and [list] as above; [load_from]: the mod's res:// folder when its Godot resources can be loaded (its rule
## Resources), "" when they can't (a zip that isn't mounted)
static func check(read: Callable, list: Callable, load_from := "") -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	var raw: PackedByteArray = read.call("mod.json")
	if raw.is_empty():
		return [_e("There's no mod.json: the game won't see this as a mod.")]
	var json := JSON.new()
	if json.parse(raw.get_string_from_utf8()) != OK or not json.data is Dictionary:
		return [_e("mod.json doesn't read (line %d: %s)." % [json.get_error_line(), json.get_error_message()])]
	var info: Dictionary = json.data
	_check_info(info, out)
	_check_files(info, read, list, out)
	_check_script(info, read, out)
	_check_patches(info, read, list, out)
	if load_from != "":
		_check_rules(info, list, load_from, out)
	return out


static func _check_info(info: Dictionary, out: Array[Dictionary]) -> void:
	var id := String(info.get("id", ""))
	if id == "":
		out.append(_e("mod.json has no \"id\"."))
	elif not RegEx.create_from_string(ID_RULE).search(id):
		out.append(_e("The id \"%s\" should be lower case letters, numbers and _ only (it's used in saves and file names)." % id))
	if String(info.get("name", "")) == "":
		out.append(_w("mod.json has no \"name\": the Mods screen will show the id."))
	if String(info.get("version", "")) == "":
		out.append(_w("mod.json has no \"version\": players can't tell an update from what they have."))
	if int(info.get("api", KotorMods.API_VERSION)) > KotorMods.API_VERSION:
		out.append(_e("It's made for a newer game (api %d; this game is %d)." % [int(info["api"]), KotorMods.API_VERSION]))
	for k: Variant in info:
		if not KNOWN_FIELDS.has(String(k)):
			var near := _nearest(String(k), KNOWN_FIELDS)
			out.append(_w("mod.json has \"%s\", which the game doesn't read%s." % [k, (" (did you mean \"%s\"?)" % near) if near != "" else ""]))
	for field: String in ["load_after", "load_before", "conflicts"]:
		if info.has(field) and not info[field] is Array:
			out.append(_e("\"%s\" should be a list: [\"other_mod\"]." % field))
	var needs: Variant = info.get("requires", [])
	if not (needs is Array or needs is Dictionary or needs is String):
		out.append(_e("\"requires\" should be a list: [\"other_mod\", \"another >= 1.2\"]."))
	var links: Variant = info.get("links", {})
	if links is Dictionary:
		for label: Variant in links:
			if not String(links[label]).begins_with("http"):
				out.append(_w("The link \"%s\" isn't a web address, so it won't show." % label))


static func _check_files(info: Dictionary, read: Callable, list: Callable, out: Array[Dictionary]) -> void:
	for field: String in FOLDER_FIELDS:
		if info.has(field) and (list.call(String(info[field])) as PackedStringArray).is_empty():
			out.append(_e("\"%s\" names the folder %s, which is empty or not there." % [field, info[field]]))
	for field: String in FILE_FIELDS:
		var rel := String(info.get(field, "")) if info.get(field) is String else ""
		if rel != "" and (read.call(rel) as PackedByteArray).is_empty():
			out.append(_e("\"%s\" names %s, which isn't there." % [field, rel]))
	for pic: Variant in info.get("pictures", []):
		if (read.call(String(pic)) as PackedByteArray).is_empty():
			out.append(_e("The picture %s isn't there." % pic))
	if info.has("conversations"):
		for f: String in list.call(String(info["conversations"])):
			if f.get_extension() == "dialogue" and not _game_has_conversation(f.get_basename()):
				out.append(_w("conversations/%s replaces nothing in the game (a new conversation is fine; a typo isn't)." % f))
	for kind: String in KotorMods.OVERRIDE_KINDS:
		if not info.has(kind):
			continue
		for f: String in list.call(String(info[kind])):
			var ext := f.get_extension().to_lower()
			if not ext in KotorMods.OVERRIDE_KINDS[kind] and ext != "import":
				out.append(_w("%s/%s isn't a kind of file the game reads there (%s)." % [info[kind], f, ", ".join(KotorMods.OVERRIDE_KINDS[kind])]))


static func _check_script(info: Dictionary, read: Callable, out: Array[Dictionary]) -> void:
	var entry := String(info.get("entry", "main.gd"))
	if entry == "":
		return
	var source := (read.call(entry) as PackedByteArray).get_string_from_utf8()
	if source == "":
		if info.has("entry"):
			out.append(_e("\"entry\" names %s, which isn't there." % entry))
		return
	if not source.contains("extends KotorMod"):
		out.append(_e("%s should start with: extends KotorMod" % entry))
	if source.contains("class_name ") and not info.has("zip"):
		out.append(_w("%s has a class_name: a folder mod's script is read as text, so leave it out (or pack the mod)." % entry))
	var rx := RegEx.create_from_string(HOOK_CALL)
	for m: RegExMatch in rx.search_all(source):
		var call := m.get_string(1)
		var name := m.get_string(2)
		if not KotorMods.HOOKS.has(name):
			var near := _nearest(name, KotorMods.HOOKS.keys().map(func(k: Variant) -> String: return String(k)))
			out.append(_e("%s asks for the hook \"%s\", which the game hasn't got%s." % [entry, name, (" (did you mean \"%s\"?)" % near) if near != "" else ""]))
		elif call == "hook" and KotorMods.HOOKS[name][0] != "modifier":
			out.append(_e("%s: %s is an event: listen with on(), not hook()." % [entry, name]))
		elif call == "on" and KotorMods.HOOKS[name][0] != "event":
			out.append(_e("%s: %s is a modifier: change it with hook(), not on()." % [entry, name]))


static func _check_patches(info: Dictionary, read: Callable, list: Callable, out: Array[Dictionary]) -> void:
	if not info.has("conversation_patches"):
		return
	var dir := String(info["conversation_patches"])
	for f: String in list.call(dir):
		if f.get_extension() != "json":
			continue
		var conv := f.get_basename()
		var parsed: Variant = JSON.parse_string((read.call(dir.path_join(f)) as PackedByteArray).get_string_from_utf8())
		if parsed is Dictionary:
			parsed = (parsed as Dictionary).get("changes", null)
		if not parsed is Array:
			out.append(_e("%s/%s isn't a list of changes." % [dir, f]))
			continue
		var text := _game_conversation(conv)
		if text == "":
			out.append(_e("%s/%s changes %s, which the game hasn't got." % [dir, f, conv]))
			continue
		var p := KotorConversationPatch.new(text, conv)
		for change: Variant in parsed:
			if change is Dictionary:
				p.apply(change, func(rel: String) -> String: return (read.call(dir.path_join(rel)) as PackedByteArray).get_string_from_utf8())
		for problem: String in p.problems:
			out.append(_e("%s/%s: %s." % [dir, f, problem]))


static func _check_rules(info: Dictionary, list: Callable, folder: String, out: Array[Dictionary]) -> void:
	if not info.has("rule_overrides"):
		return
	var dir := String(info["rule_overrides"])
	for f: String in list.call(dir):
		if not (f.ends_with(".tres") or f.ends_with(".res")):
			continue
		var def := ResourceLoader.load(folder.path_join(dir).path_join(f)) as KotorRuleDef
		if def == null:
			continue
		if def.id == "":
			out.append(_e("%s/%s has no id: set the feat's, power's, class's or template's number or name." % [dir, f]))
		if def is KotorClassDef and (def as KotorClassDef).like >= 0 and ((def as KotorClassDef).feat_column == "" or (def as KotorClassDef).power_column == ""):
			out.append(_e("%s/%s is a new class (like %d) without feat_column and power_column." % [dir, f, (def as KotorClassDef).like]))


# ---------- the game's own ----------
static func _game_conversation(conv: String) -> String:
	var path := DIALOGUE_DIR + conv.to_lower() + ".dialogue"
	return FileAccess.get_file_as_string(path) if FileAccess.file_exists(path) else ""


static func _game_has_conversation(conv: String) -> bool:
	return FileAccess.file_exists(DIALOGUE_DIR + conv.to_lower() + ".dialogue") or ResourceLoader.exists(DIALOGUE_DIR + conv.to_lower() + ".dialogue")


## the known word nearest [word], for "did you mean"; "" when none is close
static func _nearest(word: String, known: Array) -> String:
	var best := ""
	var best_score := 0.0
	var letters := _sorted_letters(word)
	for k: Variant in known:
		var score := word.similarity(String(k))
		if _sorted_letters(String(k)) == letters:
			score = 1.0                      # the same letters swapped round: "versoin"
		if score > best_score:
			best_score = score
			best = String(k)
	return best if best_score >= 0.6 else ""


static func _sorted_letters(word: String) -> String:
	var chars := Array(word.split(""))
	chars.sort()
	return "".join(chars)


static func _e(text: String) -> Dictionary:
	return {"level": "error", "text": text}


static func _w(text: String) -> Dictionary:
	return {"level": "warning", "text": text}
