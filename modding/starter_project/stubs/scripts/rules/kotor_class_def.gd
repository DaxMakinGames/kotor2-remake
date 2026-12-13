# A stub of the game's scripts/rules/kotor_class_def.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorClassDef
extends KotorRuleDef
var name
var text
var hit_die
var force_die
var skill_points
var attack: Array[int]
var saves: Array
var like
var feat_column
var power_column
var starting
var short
var color
var abilities: Array[int]
var icon
var icon_picture: Texture2D
func table() -> String:
	return ""
func renamed() -> Dictionary:
	return {}
