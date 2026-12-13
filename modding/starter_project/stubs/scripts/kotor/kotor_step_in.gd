# A stub of the game's scripts/kotor/kotor_step_in.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorStepIn
const UNARMED_REACH := 1.1
const MAX_IN := 0.9                 # the furthest a swing steps in
const MAX_BACK := 0.35              # and back
const SLACK := 0.15                 # this near the right distance it doesn't bother
const TOO_CLOSE := 0.75             # nearer than this share of the reach, it steps back
const META := &"stepping_in"
static func toward(attacker: Node3D, victim: Node3D, hit_at: float) -> void:
	pass
