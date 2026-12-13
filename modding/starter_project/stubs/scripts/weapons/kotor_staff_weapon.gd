# A stub of the game's scripts/weapons/kotor_staff_weapon.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorStaffWeapon
extends KotorMeleeWeapon
func _init() -> void:
	pass
const GRIP_FROM := 0.12            # the left hand stays this far from the right, along the shaft, at the least
const GRIP_TO := 0.7
func kind_name() -> String:
	return ""
func default_stance() -> String:
	return ""
func reach() -> float:
	return 0.0
func hit_stop() -> float:
	return 0.0
func grip_segments() -> Array:
	return []
