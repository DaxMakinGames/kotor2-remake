# A stub of the game's scripts/ui/kotor_conversation_log.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorConversationLog
extends CanvasLayer
const SCENE := "res://scenes/ui/conversation_log.tscn"     # its layout, to arrange in the editor
signal finished
const LAYER := 45
static func open(host: Node) -> KotorConversationLog:
	return null
