# A stub of the game's scripts/kotor/kotor_animator.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorAnimator
const SCENE = null
const TREE_NAME := &"AnimTree"
const GROUP := &"anim_trees"
const NO_TREE_NEEDED := ["pause1", "pause2"]     # someone who only ever stands around costs nothing extra
static func classic() -> bool:
	return false
static func play(player: AnimationPlayer, clip: String, speed := 1.0) -> void:
	pass
static func wake_tree(player: AnimationPlayer) -> void:
	pass
static func clip_of(player: AnimationPlayer) -> String:
	return ""
static func is_busy(player: AnimationPlayer) -> bool:
	return false
static func one_shot_playing(player: AnimationPlayer) -> bool:
	return false
static func lie_at_end(player: AnimationPlayer, clip: String) -> void:
	pass
static func flinch(player: AnimationPlayer) -> bool:
	return false
static func apply_setting() -> void:
	pass
