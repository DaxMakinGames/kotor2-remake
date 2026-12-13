# A stub of the game's scripts/weapons/kotor_double_lightsaber.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorDoubleLightsaber
extends KotorLightsaber
func _init() -> void:
	pass
const GRIP_FROM := 0.12
const GRIP_TO := 0.45              # the hilt's end: past it is blade
func kind_name() -> String:
	return ""
func default_stance() -> String:
	return ""
func reach() -> float:
	return 0.0
func grip_segments() -> Array:
	return []
