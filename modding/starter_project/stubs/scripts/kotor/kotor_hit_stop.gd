# A stub of the game's scripts/kotor/kotor_hit_stop.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorHitStop
const META := &"hit_stop"            # on the AnimationPlayer: [the speed it had, when it lets go (ms)]
const UNARMED := 0.04
const CRITICAL := 1.6                # times as long for a critical or a blow taking a quarter of what they have
const HEAVY_SHARE := 0.25
const NUDGE := 0.035                 # the camera's nudge on a heavy blow the player's part of, and how long it lasts
const NUDGE_SECONDS := 0.16
static func blow(attacker: Node3D, victim: Node3D, heavy: bool) -> void:
	pass
const FINISH_SCALE := 0.35           # the last enemy of a fight going down: the game slows this far for a beat
const FINISH_SECONDS := 0.55         # real time, then it eases back over FINISH_EASE
const FINISH_EASE := 0.25
static func last_down(victim: Node3D, killer: Node) -> void:
	pass
static func finishing() -> bool:
	return false
static func hold(who: Node, seconds: float) -> void:
	pass
static func release(anim: AnimationPlayer) -> void:
	pass
static func is_held(who: Node) -> bool:
	return false
