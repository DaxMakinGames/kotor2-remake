# A stub of the game's scripts/weapons/kotor_weapon.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorWeapon
extends Node3D
const NODE_NAME := "Weapon"
const POWER_SECONDS := 0.3
const STANCES := {1: "g1", 2: "g2", 3: "g3", 4: "b5", 5: "b7"}
const KINDS := {
	"w_lghtsbr": "res://scripts/weapons/kotor_lightsaber.gd", "w_shortsbr": "res://scripts/weapons/kotor_short_lightsaber.gd",
	"w_dblsbr": "res://scripts/weapons/kotor_double_lightsaber.gd",
	"w_lngswrd": "res://scripts/weapons/kotor_blade_weapon.gd", "w_vbroswrd": "res://scripts/weapons/kotor_blade_weapon.gd",
	"w_shortswrd": "res://scripts/weapons/kotor_blade_weapon.gd", "w_vbroshort": "res://scripts/weapons/kotor_blade_weapon.gd",
	"w_qtrstaff": "res://scripts/weapons/kotor_staff_weapon.gd", "w_dblswrd": "res://scripts/weapons/kotor_staff_weapon.gd",
	"w_vbrdblswd": "res://scripts/weapons/kotor_staff_weapon.gd", "w_forcepike": "res://scripts/weapons/kotor_staff_weapon.gd",
	"w_stunbaton": "res://scripts/weapons/kotor_stun_baton.gd",
	"w_waraxe": "res://scripts/weapons/kotor_blade_weapon.gd",           # the Gamorrean war axe: one-handed
	"w_warblade": "res://scripts/weapons/kotor_melee_weapon.gd",         # the Wookiee warblade: two hands, one blade
	"w_blstrpstl": "res://scripts/weapons/kotor_blaster.gd", "w_hldoblst": "res://scripts/weapons/kotor_blaster.gd",
	"w_hvyblstr": "res://scripts/weapons/kotor_blaster.gd", "w_ionblstr": "res://scripts/weapons/kotor_blaster.gd",
	"w_dsrptpstl": "res://scripts/weapons/kotor_blaster.gd", "w_sonicpstl": "res://scripts/weapons/kotor_blaster.gd",
	"w_blstrrfl": "res://scripts/weapons/kotor_blaster_rifle.gd", "w_blstrcrbn": "res://scripts/weapons/kotor_blaster_rifle.gd",
	"w_ionrfl": "res://scripts/weapons/kotor_blaster_rifle.gd", "w_dsrptrfl": "res://scripts/weapons/kotor_blaster_rifle.gd",
	"w_sonicrfl": "res://scripts/weapons/kotor_blaster_rifle.gd", "w_bowcstr": "res://scripts/weapons/kotor_blaster_rifle.gd",
	"w_rptnblstr": "res://scripts/weapons/kotor_heavy_weapon.gd", "w_hvrptbltr": "res://scripts/weapons/kotor_heavy_weapon.gd",
}
var model_name
var model_root: Node3D             # the converted model
var folding: Array
var powered
static func for_model(model: String) -> KotorWeapon:
	return null
static func held_by(n: Node) -> KotorWeapon:
	return null
func hold_model(model: Node3D) -> void:
	pass
func kind_name() -> String:
	return ""
func is_ranged() -> bool:
	return false
func is_lightsaber() -> bool:
	return false
func set_folding(parts: Array) -> void:
	pass
func folds() -> bool:
	return false
func set_powered(on: bool, seconds := POWER_SECONDS) -> bool:
	return false
func is_powered() -> bool:
	return false
func on_powered(_on: bool) -> void:
	pass
func on_textured(_mesh: MeshInstance3D, _material: StandardMaterial3D, _blade: bool) -> void:
	pass
func stance(wield := 0) -> String:
	return ""
func default_stance() -> String:
	return ""
func ready_clips(at: String) -> Array:
	return []
func draw_clips(at: String) -> Array:
	return []
func attack_clips(at: String) -> Array:
	return []
func hit_stop() -> float:
	return 0.0
func reach() -> float:
	return 0.0
func grip_segments() -> Array:
	return []
func muzzle_position() -> Vector3:
	return Vector3.ZERO
