# A stub of the game's scripts/kotor/kotor_container_ui.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
extends CanvasLayer
class_name KotorContainerUI
const SCENE := "res://scenes/ui/container.tscn"
const SIDEBAR_WIDTH := 520.0
static func open(host: Node, title: String, key: String, items: Array) -> void:
	pass
const POPUP_WIDTH := 480.0
const ROW_ICON := 46.0
var giving
func take_and_equip(it: Dictionary) -> void:
	pass
