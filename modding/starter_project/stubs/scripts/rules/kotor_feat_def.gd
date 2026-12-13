# A stub of the game's scripts/rules/kotor_feat_def.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorFeatDef
extends KotorRuleDef
var name
var text
var icon
var icon_picture: Texture2D
## While a character has the feat: bonuses to "attack", "defense", "damage", "saves" (or "fortitude", "reflex",
## "will"), "force_cost" (percent, -10 is a tenth cheaper), or a skill by name ("awareness": 2).
var bonuses: Dictionary
var min_level
var needs: Array[int]
var successor
var classes: Dictionary
func table() -> String:
	return ""
func renamed() -> Dictionary:
	return {}
