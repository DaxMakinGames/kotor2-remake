# A stub of the game's scripts/ui/kotor_choice_card.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorChoiceCard
extends CanvasLayer
signal closed(picked: int)
var title
var text
var choices: Array
static func ask(parent: Node, heading: String, words: String, options: Array) -> KotorChoiceCard:
	return null
func pick(i: int) -> void:
	pass
