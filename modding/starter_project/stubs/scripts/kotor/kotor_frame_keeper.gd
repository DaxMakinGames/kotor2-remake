# A stub of the game's scripts/kotor/kotor_frame_keeper.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorFrameKeeper
extends Node
const MIN_SCALE := 0.5
const STEP := 0.05
const EVERY := 0.5              # seconds between looks at the GPU's time
const SUSPEND_GAP := 3.0
const SETTLE_MS := 10000           # a level must have been up this long: its first frames can take seconds
var scale
var paused_by_us
func woke_up() -> void:
	pass
func pause_play() -> bool:
	return false
func dynamic() -> bool:
	return false
static func budget(target: int) -> float:
	return 0.0
static func next_scale(now: float, gpu_ms: float, budget_ms: float, top: float) -> float:
	return 0.0
