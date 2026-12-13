# A stub of the game's scripts/level/kotor_level_def.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorLevelDef
extends Resource
var module
var display_name
var lightmap_scale_rooms: Dictionary[String, float]
var change_ambient_color
var ambient_color
var change_fog
var fog_on
var fog_color
var change_sky_color
var sky_color
var bake_rooms: Array[String]
func lightmap_scale_for(room: String) -> float:
	return 0.0
func apply_mood(env: Environment) -> void:
	pass
