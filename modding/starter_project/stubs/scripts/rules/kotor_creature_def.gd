# A stub of the game's scripts/rules/kotor_creature_def.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCreatureDef
extends KotorRuleDef
var level
var class_id
var abilities: Array[int]
var hp
var natural_ac
var cr
var fort
var reflex
var will
var weapon
var powers: Array[int]
var feats: Array[int]
var grenades: Array
var skills: Array[int]
func table() -> String:
	return ""
func renamed() -> Dictionary:
	return {}
