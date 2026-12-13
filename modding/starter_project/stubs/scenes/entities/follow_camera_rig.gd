# A stub of the game's scenes/entities/follow_camera_rig.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name FollowCameraRig
extends Node3D
const SOLID_LAYERS := 10                   # the floor and the rooms' walls, not characters
const LOOK_SPEED := 0.0028                 # radians per pixel
const PITCH_MIN := -65.0
const PITCH_MAX := 35.0
const ZOOM_MIN := 1.2
const ZOOM_MAX := 8.0
const ZOOM_STEP := 0.5
const PAN_ZOOM := 0.25                     # a two-finger trackpad drag
const ZOOM_RATE := 10.0
const PERSON_HEIGHT := 1.8
const PERSON_LOOK := 1.25
const CLOSE_HEIGHT := 1.5                  # looks at the head when zoomed all the way in
var target: Node3D                 # defaults to the parent
var distance
var height
var pitch_deg
var follow
var collision_mask
var close_height
const FOLLOW_AFTER := 1.2          # Camera swings behind you: this long after you last turned it yourself
const T = null
const FIGHT_LOOK := 12.0           # enemies in a fight this near are kept in view
const CONTEXT_RATE := 1.5          # how quickly the framing changes, per second: slow enough not to be noticed
const CONTEXT_EVERY := 0.25        # seconds between looks around (rays and the enemy list)
const FOLLOW_RATE := 2.5
func apply_area_style(module: String) -> void:
	pass
func set_far(metres: float) -> void:
	pass
func fit_to_height(body_height: float) -> void:
	pass
func apply_settings() -> void:
	pass
func snap() -> void:
	pass
func zoom_by(amount: float) -> void:
	pass
func zoom_level() -> float:
	return 0.0
func context_goal() -> float:
	return 0.0
