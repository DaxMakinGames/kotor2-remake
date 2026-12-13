# A stub of the game's scripts/weapons/kotor_lightsaber.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorLightsaber
extends KotorMeleeWeapon
func kind_name() -> String:
	return ""
func is_lightsaber() -> bool:
	return false
func reach() -> float:
	return 0.0
func hit_stop() -> float:
	return 0.0
func blades() -> Array:
	return []
func blade_color() -> Color:
	return Color()
func on_textured(mesh: MeshInstance3D, material: StandardMaterial3D, blade: bool) -> void:
	pass
