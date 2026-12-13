# A stub of the game's scripts/kotor/kotor_creature.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCreature
const EFFECT_PARTS := ["flash", "smoke", "sparks"]    # emitters in a droid's model: flat white cards with no effect behind them
const DIR := "res://import/kotor/creatures/"
const WEAPON_DIR := "res://import/kotor/weapons/"
const SABER_BLADE := "w_lsabr"
const POWER_SECONDS := 0.3
const FOLDED_SCALE := 0.001        # not nothing: a scale of zero upsets the transforms under it
const PLAYER_KIT := DIR + "player_kit.json"
const PLAYER_PRESET := "res://import/kotor/player_preset.json"
const HEAD_AT_ROOT := false   # set true to test: head at the body's origin instead of the headhook bone
const VERBOSE := false        # true = print the diagnostic lines
const ALPHA_CUTOFF := 0.5
static var head_extra_rot_deg
static var flip_u
static var flip_v
static var clamp_tex
static var player_preset
const BODY_DEFAULTS := {"hit_radius": 0.25, "space": 0.35, "combat_space": 0.4, "perception": 20.0, "head_h": 30, "head_v": 15,
		"head_track": 1, "size_defense": 0, "blood": "R", "no_injured": 0, "engage": 1.4, "death_vfx": -1, "fade_delay": 0.0, "destroy_delay": 0.0}
const BODY := &"body"
static func body_data(appearance_id: int) -> Dictionary:
	return {}
static func body_of(who: Node) -> Dictionary:
	return {}
static func appearance_entry(appearance_id: int) -> Variant:
	return null
static func build_from_entry(root_name: String, entry: Dictionary, variation := 1) -> Node3D:
	return null
static func model_bounds(n: Node) -> AABB:
	return AABB()
static func reset_cache() -> void:
	pass
static var mod_appearances
const MOD_APPEARANCE_BASE := 900000      # mods' appearances are numbered from here, clear of the game's
static func body_for(appearance_id: int) -> String:
	return ""
static func build(appearance_id: int, variation := 1, into: Node3D = null, outfit := "") -> Node3D:
	return null
static func wearing(entry: Dictionary, outfit: String) -> Dictionary:
	return {}
static func player_head_name() -> String:
	return ""
static func build_player(base_appearance := 137, worn_letter := "", worn_texture := 1, worn_files := {}) -> Node3D:
	return null
const DARK_STAGES := [40, 30, 20, 10]
static func dark_stage(alignment: int) -> int:
	return 0
static func dark_head_texture(head: String, alignment: int) -> String:
	return ""
static func show_alignment(player: Node) -> void:
	pass
static func kit_heads(male: bool) -> Array:
	return []
static func face_set_of(entry: Dictionary) -> String:
	return ""
static func copy_head(root: Node3D, from: Node3D) -> bool:
	return false
static func can_hold(root: Node3D) -> bool:
	return false
static func built_in_weapon(root: Node3D, model: String) -> MeshInstance3D:
	return null
static func attach_weapon(root: Node3D, model: String) -> Node3D:
	return null
static func set_weapon_power(root: Node, on: bool, seconds := POWER_SECONDS) -> bool:
	return false
static func cycle_player(what: String, step: int) -> void:
	pass
static func save_player_preset() -> void:
	pass
static func toggle_uv(which: String) -> void:
	pass
static func finalize(root: Node3D) -> void:
	pass
static func nudge_head(root: Node3D, delta_deg: Vector3) -> void:
	pass
