# A stub of the game's scripts/ui/kotor_duel_rules.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorDuelRules
extends CanvasLayer
const SCENE := "res://scenes/ui/duel_rules.tscn"     # its card, to arrange in the editor
const LAYER := 24
const TOP := 64.0
const RESTRICTED := "No Force powers, party or inventory"
static func ensure() -> KotorDuelRules:
	return null
func showing() -> String:
	return ""
