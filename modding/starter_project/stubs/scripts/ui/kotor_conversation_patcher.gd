# A stub of the game's scripts/ui/kotor_conversation_patcher.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorConversationPatcher
extends KotorModToolPanel
const DEFAULT_MOD := "my_conversations"
const END := "END"
func _init() -> void:
	pass
func open(which: String) -> bool:
	return false
static func shown(words: String) -> String:
	return ""
func patched() -> KotorConversationPatch:
	return null
func change_line(node: String, words: String) -> void:
	pass
func add_answer(node: String, words: String, to: String) -> void:
	pass
func hide_answer(node: String, reply: String) -> void:
	pass
func change_answer(node: String, reply: String, words: String) -> void:
	pass
func changes() -> Array[Dictionary]:
	return []
static func describe(c: Dictionary) -> String:
	return ""
func save_patch() -> String:
	return ""
