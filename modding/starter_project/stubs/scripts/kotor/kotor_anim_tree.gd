# A stub of the game's scripts/kotor/kotor_anim_tree.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorAnimTree
extends AnimationTree
const PACE_RATE := 5.0          # how quickly a walk becomes a run (a fifth of a second)
const SETTLE := 0.1             # a looping clip waits this long after a change: someone dithering doesn't restart a fade
const SLOTS := ["A", "B", "C"]  # three, so the slot being faded out is never the one being filled
const WALK := "walk"
const RUN := "run"
const STAND_IN := "pause1"      # for a body that has no walk or no run
const STRIDE_STOP := 0.12       # leaving a walk or run, the stride winds down this fast, as the body stops (no stepping on the spot)
const RATE_LIMITS := Vector2(0.45, 1.3)   # the stride's pace against the body's speed, at the most: a crawl, a scurry
const SPEED_FOLLOW := 12.0      # how quickly the measured speed follows the body (a second)
const TELEPORT := 1.0           # further than this in a frame is a jump, not a step: not counted
const TURN_START := 1.0         # radians a second the body turns standing before its feet step round
const TURN_FULL := 4.0          # and at which the shuffle's in full
const SHUFFLE_MAX := 0.7
const SHUFFLE_IN := 12.0        # how quickly the shuffle comes in, and goes
const SHUFFLE_OUT := 4.0
const LEGS := ["lthigh_g", "rthigh_g"]
const MATCH_BONES := ["lfoot_g", "rfoot_g", "lhand_g", "rhand_g"]   # what's compared to find the nearest frame
const MATCH_FROM := "pelvis_g"
const MATCH_SAMPLES := 24
const MOVING := 0.3             # metres a second: slower than this the body is standing, whatever its legs do
const ON_THE_SPOT := 0.25       # seconds a walk or run goes nowhere before it's taken to be on the spot
var clip
var ground_speed
var turn_rate
var shuffle
func prepare(player: AnimationPlayer) -> void:
	pass
const FIT_LIMITS := Vector2(0.75, 1.35)     # never so far off that a walk looks like a scurry or a crawl
const FIT_SAMPLES := 48
const PLANTED := 0.04                       # a foot within this of its lowest is on the ground
func natural_ground_speed(clip: String) -> float:
	return 0.0
func has_shuffle() -> bool:
	return false
func take_over() -> void:
	pass
func play_clip(wanted: String, speed := 1.0) -> void:
	pass
func flinch() -> void:
	pass
func playing_clip() -> String:
	return ""
func best_start(clip: String) -> float:
	return 0.0
