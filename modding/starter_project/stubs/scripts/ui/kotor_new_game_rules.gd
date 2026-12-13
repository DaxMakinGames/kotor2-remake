# A stub of the game's scripts/ui/kotor_new_game_rules.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorNewGameRules
extends CanvasLayer
signal started
signal cancelled
const SCENE := "res://scenes/ui/menu/new_game_rules.tscn"
static func open(host: Node) -> KotorNewGameRules:
	return null
func picks() -> Dictionary:
	return {}
