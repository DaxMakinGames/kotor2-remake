# A stub of the game's scripts/weapons/kotor_ranged_weapon.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorRangedWeapon
extends KotorWeapon
const HOOKS := ["bullethook", "muzzlehook"]
const STYLES := {
	"w_ionblstr": {"color": Color(0.55, 0.8, 1.0)},
	"w_ionrfl": {"color": Color(0.55, 0.8, 1.0), "width": 1.2},
	"w_dsrptpstl": {"color": Color(0.7, 1.0, 0.45), "width": 0.8, "length": 1.3},
	"w_dsrptrfl": {"color": Color(0.7, 1.0, 0.45), "width": 0.9, "length": 1.5},
	"w_sonicpstl": {"color": Color(0.8, 0.7, 1.0), "width": 0.6, "ripple": true},
	"w_sonicrfl": {"color": Color(0.8, 0.7, 1.0), "width": 0.7, "ripple": true},
	"w_bowcstr": {"color": Color(0.35, 1.0, 0.4), "width": 2.0, "length": 1.4},
	"w_hvyblstr": {"width": 1.4},
	"w_hldoblst": {"width": 0.8, "length": 0.8},
	"w_rptnblstr": {"width": 0.85, "burst": 3},
	"w_hvrptbltr": {"width": 1.1, "burst": 4},
}
func kind_name() -> String:
	return ""
func is_ranged() -> bool:
	return false
func muzzle_position() -> Vector3:
	return Vector3.ZERO
func shot_style() -> Dictionary:
	return {}
