# A stub of the game's scripts/rules/kotor_effect_piece.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorEffectPiece
extends Resource
var amount
var dice
var per_level
var seconds
var radius
var dc
var half_on_save
var visual
var sound
## as the rules keep it (KotorRuleDef.changes)
func to_dict() -> Dictionary:
	return {}
