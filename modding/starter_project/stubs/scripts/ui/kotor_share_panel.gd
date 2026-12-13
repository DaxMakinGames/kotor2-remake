# A stub of the game's scripts/ui/kotor_share_panel.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorSharePanel
extends KotorModToolPanel
var code_box: LineEdit
var paste_box: LineEdit
signal applied(restart: Array)
func _init() -> void:
	pass
func read(code: String) -> bool:
	return false
