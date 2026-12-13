# A stub of the game's scripts/mods/kotor_conversation_patch.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorConversationPatch
extends RefCounted
const OPS := ["set_text", "hide_reply", "add_reply", "add_check", "add_action", "go_to", "add_nodes"]
var conv
var touched: Array[String]
var problems: Array[String]
func _init(text: String, conversation := "") -> void:
	pass
## the conversation as text again, for Dialogue Manager to read
func text() -> String:
	return ""
func has_node(node: String) -> bool:
	return false
## the words someone speaks on [node] (an entry, "e3"), with its speaker kept
func set_text(node: String, words: String) -> bool:
	return false
## takes away the answers that lead to [reply] ("r115"): from every line, or only [in_node]'s
func hide_reply(reply: String, in_node := "") -> bool:
	return false
## a new answer on [in_node]: [words] said, going to [to] (a line of the game's or one add_nodes added), offered only
## when [check] (a mod's conversation check, or the game's condition script) passes. [at]: its place among the
## answers, -1 for last.
func add_reply(in_node: String, words: String, to: String, check := "", at := -1) -> bool:
	return false
## the answers leading to [reply] are offered only when [check] passes too
func add_check(reply: String, check: String, in_node := "") -> bool:
	return false
## [action] (a mod's conversation action, or a game script) runs when [node] is reached, before its words
func add_action(node: String, action: String) -> bool:
	return false
## after [node], the conversation goes to [to] instead of where it went (each plain "=> " jump in it; answers stay)
func go_to(node: String, to: String) -> bool:
	return false
## new lines of the mod's own, in the conversation's own format ("~ cells_e1", "101atton: ...", "=> r5"). Their names
## must be new: start them with the mod's id, so two mods can't pick the same.
func add_nodes(dialogue_text: String) -> bool:
	return false
## one change from a patch file: {"op": ..., and its fields}. [read_file] reads a file the change names (add_nodes'
## "file"), from the mod.
func apply(change: Dictionary, read_file: Callable = Callable()) -> bool:
	return false
