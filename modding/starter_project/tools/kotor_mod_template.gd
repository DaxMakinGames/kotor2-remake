@tool
class_name KotorModTemplate
extends RefCounted
## A new mod's starting files, for the KOTOR dock's New Mod: mod.json, a main.gd with a working example of each kind
## picked, and the folders those kinds read, each with a short note on what goes in it. Everything it writes runs as is.

const KINDS := {               # kind -> [label, what it adds]
	"gameplay": ["Gameplay (hooks)", "main.gd changing a number the game asks for, with a setting"],
	"items": ["New items", "an items folder (KotorItemDef resources) read at start"],
	"textures": ["Textures", "a textures folder: pictures that replace the game's by name"],
	"models": ["Models", "a models folder: .glb files that replace the game's by name"],
	"sounds": ["Sounds and voices", "a sounds folder: sounds that replace the game's by name"],
	"conversations": ["Whole conversations", "a conversations folder: .dialogue files that replace the game's"],
	"conversation_patches": ["Conversation patches", "a conversation_patches folder: changes to single lines"],
	"rules": ["Feats, powers, classes", "a rules folder for KotorFeatDef, KotorPowerDef, KotorClassDef resources"],
	"companion": ["A companion", "main.gd adding a party member of the mod's own"],
	"hud": ["A HUD widget", "main.gd adding a small panel to the HUD"],
	"menu_tab": ["A menu page", "main.gd adding a page to the game menu"],
	"ai": ["Enemy behaviour", "main.gd giving a creature template a way to fight of the mod's own"],
}
const SCRIPT_KINDS := ["gameplay", "items", "companion", "hud", "menu_tab", "ai"]


## "My Great Mod" -> "my_great_mod"
static func id_for(mod_name: String) -> String:
	var out := ""
	for c: String in mod_name.to_lower().strip_edges():
		out += c if (c >= "a" and c <= "z") or (c >= "0" and c <= "9") else "_"
	while out.contains("__"):
		out = out.replace("__", "_")
	return out.trim_prefix("_").trim_suffix("_")


## writes the mod into [folder] (made if it isn't there; files already there are kept); the files written
static func make(folder: String, mod_name: String, author: String, kinds: Array) -> Array[String]:
	var written: Array[String] = []
	var id := id_for(mod_name)
	DirAccess.make_dir_recursive_absolute(folder)
	var info := {"id": id, "name": mod_name, "version": "0.1.0", "author": author, "description": "What it does, in a line or two.",
			"api": KotorMods.API_VERSION, "tags": []}
	var wants_script := kinds.any(func(k: Variant) -> bool: return SCRIPT_KINDS.has(String(k)))
	if not wants_script:
		info["entry"] = ""
	var folders := {"textures": "textures", "models": "models", "sounds": "sounds", "conversations": "conversations",
			"conversation_patches": "conversation_patches", "rules": "rule_overrides"}
	for k: Variant in kinds:
		var kind := String(k)
		if folders.has(kind):
			var field := "rule_overrides" if kind == "rules" else kind
			info[field] = folders[kind]
			_write(folder.path_join(folders[kind]).path_join("README.txt"), _folder_note(kind), written)
	if kinds.has("items"):
		_write(folder.path_join("items/README.txt"), "KotorItemDef resources (right-click → New Resource → KotorItemDef), read by main.gd's add_items_in(\"items\").\n", written)
	_write(folder.path_join("mod.json"), JSON.stringify(info, "  ") + "\n", written)
	if wants_script:
		_write(folder.path_join("main.gd"), _script(id, mod_name, kinds), written)
	_write(folder.path_join("CHANGELOG.md"), "0.1.0: the first version.\n", written)
	return written


static func _write(path: String, text: String, written: Array[String]) -> void:
	if FileAccess.file_exists(path):
		return
	DirAccess.make_dir_recursive_absolute(path.get_base_dir())
	var f := FileAccess.open(path, FileAccess.WRITE)
	if f != null:
		f.store_string(text)
		written.append(path)


static func _folder_note(kind: String) -> String:
	match kind:
		"textures":
			return "Pictures (PNG, TGA, JPG, WebP) named as the game's texture they replace, such as pmbj01.png.\nLater mods in the load order win; the Mods screen's File conflicts lets players pick.\n"
		"models":
			return "Models (.glb) named as the game's model they replace. Keep the original's bone names on a body.\n"
		"sounds":
			return "Sounds (.ogg, .wav, .mp3) named as the game's sound, voice line or music they replace.\n"
		"conversations":
			return "Whole conversations (.dialogue) named as the game's they replace, or new ones a script starts.\nTo change single lines instead, use conversation_patches.\n"
		"conversation_patches":
			return """One file per conversation, named after it (101atton.json), holding a list of changes:
[
  {"op": "set_text", "node": "e3", "text": "New words for entry 3"},
  {"op": "hide_reply", "reply": "r115"},
  {"op": "add_reply", "in": "e2", "text": "A new answer", "to": "mymod_e1", "check": "my_check"},
  {"op": "add_check", "reply": "r3", "check": "!my_check"},
  {"op": "add_action", "node": "e5", "action": "my_action"},
  {"op": "go_to", "node": "e0", "to": "mymod_e1"},
  {"op": "add_nodes", "file": "extra.dialogue"}
]
Line ids (e3, r115) are in the game's import/kotor/dialogue/<conv>.dialogue after "~ ". Name new lines after the mod.
"""
		"rules":
			return "KotorFeatDef, KotorPowerDef, KotorClassDef and KotorCreatureDef resources (right-click → New Resource).\nSet id to change the game's entry, or a new number (9000 and up) for a new one. See data/rules/README.md.\n"
	return ""


static func _script(id: String, mod_name: String, kinds: Array) -> String:
	var lines := PackedStringArray([
		"extends KotorMod",
		"## %s. Everything here is called once the mod loads: _mod_ready() sets up what the mod changes." % mod_name,
		"",
	])
	if kinds.has("ai"):
		lines.append_array(["", "# an enemy that runs when it's badly hurt (set_template_ai below gives it to a template)",
			"class Coward extends KotorAI:",
			"\tfunc think(enemy: Node3D, target: Node3D) -> bool:",
			"\t\tif KotorCombat.hit_points(enemy) * 3 < KotorCombat.max_hit_points(enemy):",
			"\t\t\treturn flee(enemy, target)",
			"\t\treturn false", ""])
	lines.append_array(["", "func _mod_ready() -> void:"])
	var body := PackedStringArray()
	if kinds.has("gameplay"):
		body.append_array(['\tadd_option(&"xp_scale", "Experience multiplier", TYPE_FLOAT, 1.25, 0.5, 3.0, 0.25)',
			'\thook(&"xp_award", func(xp: int, _ctx: Dictionary) -> int:',
			'\t\treturn roundi(xp * float(setting(&"xp_scale"))))'])
	if kinds.has("items"):
		body.append('\tadd_items_in("items")')
	if kinds.has("companion"):
		body.append_array(['\t# a companion of the mod\'s own: recruit_companion("%s_ally") when the story brings them in' % id,
			'\tadd_companion("%s_ally", {"name": "Sela", "appearance": 137, "class": 2, "level": 3,' % id,
			'\t\t\t"abilities": [12, 16, 12, 12, 10, 14], "gear": {"armor": "a_light_x02"}, "barks": "p_atton"})',
			'\ton(&"game_started", func(_new_game: bool) -> void: recruit_companion("%s_ally", false))' % id])
	if kinds.has("hud"):
		body.append_array(['\t# made again with each level\'s HUD: here, the level\'s name', '\tadd_hud_widget("where", func() -> Control:',
			'\t\tvar l := Label.new()',
			'\t\tl.text = Kotor.current_module.to_upper()',
			'\t\tl.add_theme_font_size_override("font_size", 14)',
			'\t\treturn l, "top_right")'])
	if kinds.has("menu_tab"):
		body.append_array(['\tadd_menu_tab("%s", func() -> Control:' % mod_name.left(14),
			'\t\tvar l := Label.new()',
			'\t\tl.text = "The mod\'s own page."',
			'\t\treturn l)'])
	if kinds.has("ai"):
		body.append('\tset_template_ai("n_sithtrooper001", Coward.new())')
	if body.is_empty():
		body.append("\tpass")
	lines.append_array(body)
	return "\n".join(lines) + "\n"
