# A stub of the game's scripts/kotor/kotor_anim_builder.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorAnimBuilder
const FILE := "res://import/kotor/creatures/anims.json"
const APPLY_POSITIONS := true
const LOOPING := ["pause1", "pause2", "ready", "walk", "run", "walkback", "g1r1", "g2r1", "g3r1", "g8r1", "listen", "tlknorm", "g1x1"]
const FACE_SHAPES := 16
const EYE_PARTS := ["eyela", "eyellid", "eyera", "eyerlid"]
const EYE_CLIP := "pause2"          # the longest idle: 31 keys of blinks and glances over 17 seconds
const EYES_IN_CLIP := ["die", "dead"]   # eyes that close with the body; every other clip leaves them to the eye player
const EYE_PLAYER := "EyePlayer"
const FACE_FPS := 30.0     # lip shape N is the "talk" pose at N / FACE_FPS seconds
const STUNT_ROOT := "cutscenedummy"   # in a stunt model's own animations this holds a place on the map
const EVENTS_SCRIPT := "res://scripts/kotor/kotor_anim_events.gd"
const VERBOSE := false    # true = print the checks and per-animation lines
static func stunt_position(body_name: String, clip: String) -> Vector3:
	return Vector3.ZERO
static func stunt_home(body_name: String) -> Vector3:
	return Vector3.ZERO
static func line_clip_name(id: int) -> String:
	return ""
static func script_clip_name(id: int) -> String:
	return ""
static func build_extra(player: AnimationPlayer, clip: String) -> bool:
	return false
static func play_extra(player: AnimationPlayer, clip: String, speed := 1.0) -> bool:
	return false
static func own_clip(player: AnimationPlayer, clip: String) -> String:
	return ""
static func has_own_clips(n: Node) -> bool:
	return false
static func has_own_clips_body(body_name: String) -> bool:
	return false
static func is_machine(n: Node) -> bool:
	return false
static func is_machine_body(body_name: String) -> bool:
	return false
static func hook_rotation(skel: Skeleton3D, body_name: String, node_name: String) -> Quaternion:
	return Quaternion()
static func face_poses(skel: Skeleton3D, rest_name: String, face_set: String) -> Dictionary:
	return {}
static func eyes_shut(who: Node) -> void:
	pass
static func eyes_open(who: Node) -> void:
	pass
static func event_time(anim: Animation, event: String) -> float:
	return 0.0
static func event_times(anim: Animation, event: String) -> Array:
	return []
static func has_swing_event(anim: Animation) -> bool:
	return false
static func add_animations(root: Node3D) -> AnimationPlayer:
	return null
