# A stub of the game's scripts/ui/kotor_mod_tool_panel.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorModToolPanel
extends Control
signal closed
var body: VBoxContainer
var title_row: HBoxContainer
func _init(title: String) -> void:
	pass
func shut() -> void:
	pass
static func column(parent: Control, title: String, stretch := 1.0) -> VBoxContainer:
	return null
static func button(text: String, primary := false) -> Button:
	return null
