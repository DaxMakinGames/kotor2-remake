# A stub of the game's scripts/rules/kotor_power_def.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorPowerDef
extends KotorRuleDef
var name
var text
var cost
var icon
var icon_picture: Texture2D
## What a new power does, in order, with no code (KotorEffectPiece). A mod's function (on_power) can add more.
var effects: Array[KotorEffectPiece]
var game_script
var levels: Dictionary
var needs: Array[int]
var master
var target_range
var hostile
var cast_clip
var cast_seconds
var sound
var form
func table() -> String:
	return ""
func renamed() -> Dictionary:
	return {}
