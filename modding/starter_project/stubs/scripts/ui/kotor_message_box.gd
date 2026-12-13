# A stub of the game's scripts/ui/kotor_message_box.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorMessageBox
extends CanvasLayer
const SCENE := "res://scenes/ui/message_box.tscn"     # its layout, to arrange in the editor
signal finished
const LAYER := 46
var title
var text
var footnote
static func open(host: Node, heading: String, body: String, note := "") -> KotorMessageBox:
	return null
func close() -> void:
	pass
