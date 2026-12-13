@tool
extends VBoxContainer
## The KOTOR Mod Kit dock: the game to test in, the mod you're making (a folder in res://mods/), and what to do with it:
## New mod, Check, Package .zip (in dist/), Run in game (the game loads every mod in res://mods/ straight from here and
## reloads one when you save its files), and the folders.

const GAME_SETTING := "kotor/game_path"
const DOCS := "https://daxmakingames.github.io/kotor2-remake/Mod-Starter-Project/"
const MODS := "res://mods/"
const DIST := "res://dist/"

var _game: Label
var _mod: OptionButton
var _out: RichTextLabel
var _playing := 0


func _ready() -> void:
	add_theme_constant_override("separation", 6)
	add_child(_heading("Game"))
	_game = Label.new()
	_game.autowrap_mode = TextServer.AUTOWRAP_ARBITRARY
	add_child(_game)
	_button("Find the game…", "Pick KOTOR2.app, KOTOR2.exe or KOTOR2.x86_64 where Setup installed it", _find_game)
	add_child(_heading("Mod"))
	_mod = OptionButton.new()
	add_child(_mod)
	_button("New mod…", "A new mod in res://mods/: mod.json, main.gd and the folders for what it does", _new_mod)
	_button("Check", "Look the mod over: mod.json, the files it names, its hooks and conversation patches", _check)
	_button("Package .zip", "The one file players drop in their mods folder, in dist/", _package)
	_button("Run in game", "Start the game with your mods from here on; saving a file reloads that mod", _run_game)
	_button("Open mods folder", "", func() -> void: OS.shell_open(ProjectSettings.globalize_path(MODS)))
	_button("Open game folder", "", func() -> void:
		if _game_folder() != "":
			OS.shell_open(_game_folder()))
	_button("Modding guide  ↗", "", func() -> void: OS.shell_open(DOCS))
	_out = RichTextLabel.new()
	_out.fit_content = true
	_out.scroll_following = true
	_out.custom_minimum_size = Vector2(0, 180)
	_out.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_out.selection_enabled = true
	add_child(_out)
	_show_game()
	_fill_mods()


func _heading(text: String) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_color_override("font_color", Color(0.55, 0.75, 1.0))
	return l


func _button(text: String, tip: String, fn: Callable) -> void:
	var b := Button.new()
	b.text = text
	b.tooltip_text = tip
	b.pressed.connect(fn)
	add_child(b)


func _say(line: String) -> void:
	_out.append_text(line + "\n")


# ---------- the game ----------
func _game_path() -> String:
	return String(ProjectSettings.get_setting(GAME_SETTING, ""))


func _game_folder() -> String:
	var p := _game_path()
	return p.get_base_dir() if p != "" else ""


func _show_game() -> void:
	_game.text = _game_path() if _game_path() != "" else "Not found yet"


func _find_game() -> void:
	var d := EditorFileDialog.new()
	d.access = EditorFileDialog.ACCESS_FILESYSTEM
	d.file_mode = EditorFileDialog.FILE_MODE_OPEN_ANY
	d.filters = PackedStringArray(["*.app", "*.exe", "*.x86_64", "*.AppImage"])
	d.file_selected.connect(_game_picked)
	d.dir_selected.connect(_game_picked)
	d.visibility_changed.connect(func() -> void:
		if not d.visible:
			d.queue_free())
	EditorInterface.popup_dialog_centered(d, Vector2i(900, 600))


func _game_picked(path: String) -> void:
	ProjectSettings.set_setting(GAME_SETTING, path)
	ProjectSettings.save()
	_show_game()
	_say("Game: " + path)


## the program to start: inside a Mac .app, the binary in Contents/MacOS
static func executable(path: String) -> String:
	if path.ends_with(".app"):
		var inside := path.path_join("Contents/MacOS")
		for f: String in DirAccess.get_files_at(inside):
			return inside.path_join(f)
	return path


# ---------- mods ----------
func _fill_mods(select := "") -> void:
	_mod.clear()
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(MODS))
	for d: String in DirAccess.get_directories_at(MODS):
		if FileAccess.file_exists(MODS.path_join(d).path_join("mod.json")):
			_mod.add_item(d)
			_mod.set_item_metadata(_mod.item_count - 1, MODS + d)
			if MODS + d == select:
				_mod.select(_mod.item_count - 1)


func _mod_folder() -> String:
	return String(_mod.get_item_metadata(_mod.selected)) if _mod.selected >= 0 else ""


func _new_mod() -> void:
	var dialog := ConfirmationDialog.new()
	dialog.title = "New mod"
	dialog.ok_button_text = "Make it"
	var box := VBoxContainer.new()
	box.custom_minimum_size = Vector2(460, 0)
	dialog.add_child(box)
	var name_edit := LineEdit.new()
	name_edit.placeholder_text = "Its name, as players see it"
	box.add_child(name_edit)
	var author := LineEdit.new()
	author.placeholder_text = "Author"
	box.add_child(author)
	var grid := GridContainer.new()
	grid.columns = 2
	box.add_child(grid)
	var picks: Dictionary[String, CheckBox] = {}
	for kind: String in KotorModTemplate.KINDS:
		var c := CheckBox.new()
		c.text = String(KotorModTemplate.KINDS[kind][0])
		c.tooltip_text = String(KotorModTemplate.KINDS[kind][1])
		c.button_pressed = kind == "gameplay"
		grid.add_child(c)
		picks[kind] = c
	dialog.confirmed.connect(func() -> void:
		var id := KotorModTemplate.id_for(name_edit.text)
		if id == "":
			_say("New mod: give it a name first.")
			return
		var kinds := picks.keys().filter(func(k: String) -> bool: return picks[k].button_pressed)
		var folder := MODS + id
		var written := KotorModTemplate.make(ProjectSettings.globalize_path(folder), name_edit.text.strip_edges(), author.text.strip_edges(), kinds)
		_say("New mod %s: %d files." % [folder, written.size()])
		EditorInterface.get_resource_filesystem().scan()
		_fill_mods(folder)
		if FileAccess.file_exists(folder.path_join("main.gd")):
			EditorInterface.edit_script.call_deferred(load(folder.path_join("main.gd"))))
	dialog.visibility_changed.connect(func() -> void:
		if not dialog.visible:
			dialog.queue_free())
	EditorInterface.popup_dialog_centered(dialog)
	name_edit.grab_focus.call_deferred()


## the checker's findings; how many errors (-1 with no mod picked)
func _check() -> int:
	var folder := _mod_folder()
	if folder == "":
		_say("No mod picked.")
		return -1
	_out.clear()
	var found := KotorModChecker.check_folder(folder)
	var errors := found.filter(func(f: Dictionary) -> bool: return f["level"] == "error").size()
	_say("Checked %s: %s." % [folder, "no problems" if found.is_empty() else "%d error(s), %d warning(s)" % [errors, found.size() - errors]])
	for f: Dictionary in found:
		_say(("✕ " if f["level"] == "error" else "!  ") + String(f["text"]))
	return errors


func _package() -> void:
	if _check() != 0:
		_say("Not packaged: fix the errors first.")
		return
	var problems: Array[String] = []
	var zip := KotorModPacker.pack(_mod_folder(), DIST, problems)
	if zip == "":
		_say("Not packaged: " + ", ".join(problems))
		return
	_say("Packaged: " + zip)
	OS.shell_show_in_file_manager(zip)


func _run_game() -> void:
	var exe := executable(_game_path())
	if exe == "" or not FileAccess.file_exists(exe):
		_say("Find the game first (the Setup-installed KOTOR2).")
		return
	var mods := ProjectSettings.globalize_path(MODS).trim_suffix("/")
	var pid := OS.create_process(exe, ["--", "--mods-from=" + mods])
	if pid <= 0:
		_say("The game didn't start: %s" % exe)
		return
	_playing = pid
	_say("The game is running with your mods from %s. Save a file and that mod reloads." % mods)
