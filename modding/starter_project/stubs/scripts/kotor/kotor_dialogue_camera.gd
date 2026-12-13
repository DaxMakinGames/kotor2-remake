# A stub of the game's scripts/kotor/kotor_dialogue_camera.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorDialogueCamera
extends Camera3D
const DEFAULT_FOV := 55.0
const SHOULDER_BACK := 1.1
const SHOULDER_SIDE := 0.8           # far enough out that the listener doesn't hide the speaker
const MIN_SHOULDER_ARM := 1.0        # closer to the listener than this and the shot is all shoulder
const PROFILE_DISTANCE := 2.2        # the side-on shot for when a wall leaves no room behind the listener
const WALL_MARGIN := 0.25
const MAX_STATIC_DISTANCE := 12.0
const MIN_ACTOR_DISTANCE := 0.7      # a static camera nearer than this is inside somebody
const WORLD_LAYERS := 11             # what blocks the camera: walkmeshes, doors and room walls
const DEBUG_LABEL_LAYER := 2         # the level's marker labels; hidden from this camera
const EYE_HEIGHT := 1.55
const HEAD_HEIGHT := 1.6
const AUTHORED_READING := 5           # how the file's rotation reads: w x y z, turned from +Y. Checked by step41 against the characters.
const BASES := [Vector3(1, 0, 0), Vector3(0, 1, 0), Vector3(-1, 0, 0), Vector3(0, -1, 0)]
const CLOSE_FOV := 32.0
const CLOSE_DISTANCES := [0.95, 0.7]
const CLOSE_ANGLES := [20.0, 55.0, 90.0]   # degrees off the speaker's front, tried in this order
const CLOSE_AIM_DROP := 0.06         # aim below the face: the subtitles cover the bottom of the screen
const CLOSE_FACE_ACROSS := -0.2      # how far right of centre the face sits, as a share of the screen: replies go on the right
const MIN_LISTENER_GAP := 0.5        # a camera nearer the listener than this is inside them
const MAX_FLOOR_STEP := 0.6          # a bigger jump in the floor between camera and speaker is a wall
const FLOOR_STEP := 0.2
const FACE_BONE := "f_jaw"
const CLOSE_FOLLOW := 6.0
const CLOSE_TURN_FOLLOW := 2.0
const HEAD_BONE := "head_g"
const HOOK_TO_CAMERA := Basis(Vector3(1, 0, 0), Vector3(0, 0, -1), Vector3(0, 1, 0))
const MAX_AUTHORED_FACE := 8.0        # a speaker further from their authored camera than this gets a close-up
const FADE_IN := 3                    # the conversation file's numbers for a line's fade
const FADE_OUT := 4
const HOOK_BONES := ["talkdummy", "headconjure"]
static var variant
const DOF_BEHIND := 1.2              # metres behind the face where the blur starts
const DOF_TRANSITION := 3.5          # and how far it takes to reach full blur
const DOF_AMOUNT := 0.07
const DOF_EASE := 0.6                # seconds for the blur to come in
const REPLY_FOV := 42.0
const OPENING_WIDER := 1.6           # the first close-up starts this much further out...
const OPENING_SECONDS := 2.4         # ...and comes in over this long
const LONG_LINE := 6.0               # a line this long (seconds of voice) or longer pushes in on the face...
const LONG_PUSH := 0.8               # ...to this share of the distance, over the line
var replying
func _init() -> void:
	pass
func begin(static_cameras: Dictionary) -> void:
	pass
func finish() -> void:
	pass
static func cycle_variant() -> void:
	pass
func reframe() -> void:
	pass
func path_playing() -> bool:
	return false
func play_path(path: Dictionary, rest_pos: Array) -> void:
	pass
const EASE := 0.4
const CORNER := 0.25
const CORNER_ANGLE := 25.0
static func build_path(path: Dictionary, rest_pos: Array, to_local: Transform3D) -> Animation:
	return null
static func round_corners(keys: Array) -> Array:
	return []
static func warp(t: float, length: float) -> float:
	return 0.0
static func yaw_direction(q: Array, v: int) -> Vector3:
	return Vector3.ZERO
func frame(speaker: Node3D, listener: Node3D, cam_id: int, fov_override: float,
		cam_h: float, tar_h: float, angle: int, speaking := true) -> void:
	pass
func push(from: float, to: float, seconds: float) -> void:
	pass
func line_began(seconds: float) -> void:
	pass
func reply_shot(player: Node3D) -> void:
	pass
const RECORDING_FOV := 38.0
const RECORDING_ANGLES := [25.0, 0.0, 50.0, 75.0]
const RECORDING_MARGIN := 1.75       # the figure's height times this fills the screen: the subtitles and replies take a
const RECORDING_RAISE := 0.08        # aim this share of its height above its middle, so it sits low, under the subtitles
static func face_point(n: Node3D) -> Vector3:
	return Vector3.ZERO
static func focus_point(n: Node3D) -> Vector3:
	return Vector3.ZERO
