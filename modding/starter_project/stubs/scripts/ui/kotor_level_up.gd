# A stub of the game's scripts/ui/kotor_level_up.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorLevelUp
extends CanvasLayer
signal finished
const ATTRIBUTE := "Attribute"
const SKILLS := "Skills"
const POWERS := "Force powers"
const FEATS := "Feats"
const REVIEW := "Review"
const ABILITY_TEXT := [
	"Melee attack and damage, and how much can be carried.",
	"Ranged attack, Defense and Reflex saves; Stealth, Security.",
	"Vitality each level and Fortitude saves.",
	"Skill points each level; Computer Use, Demolitions, Repair.",
	"Force points, Will saves and Awareness.",
	"Force points for a Consular and Persuade; lowers Force power costs for some.",
]
var key
var choices
var steps: Array[String]
var step
var levels_taken
func begin(member_key: String) -> void:
	pass
func current() -> String:
	return ""
const CIRCLE := 40.0
