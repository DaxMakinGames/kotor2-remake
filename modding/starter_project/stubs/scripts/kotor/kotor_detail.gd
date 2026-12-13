# A stub of the game's scripts/kotor/kotor_detail.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorDetail
extends Node
const CHECK_EVERY := 0.25
const GROUPS: Array[StringName] = [&"player", &"npc", &"hostile"]
const TOUCHES_REACH := 40.0        # metres: past this a planted foot or a turned head is a pixel or two
const SHADOW_REACH := 35.0         # a character's own shadow past this
const BODY_RADIUS := 1.2           # how far round a character's middle counts as them, for "on screen"
const RELEARN_EVERY := 20         # checks (five seconds)
const META := &"detail"            # on each character: {"touches": [modifiers], "meshes": [[mesh, its shadow setting]], "on": bool, "shadow": bool}
var enabled
const FULL_RATE_REACH := 30.0      # on screen and nearer than this: every frame
const HALF_RATE_REACH := 60.0      # on screen and nearer than this: every 2nd frame; past it, every 4th
const OFF_SCREEN_NEAR := 3         # off screen within FULL_RATE_REACH (their shadow may still be in view)
const OFF_SCREEN_FAR := 6
const DRAW_DISTANCES := {"Full": [1.0, 0.0, 35.0, 1.5], "Balanced": [2.0, 80.0, 35.0, 1.0], "Fast": [4.0, 50.0, 20.0, 0.6]}
func seen(at: Vector3, radius: float = BODY_RADIUS) -> bool:
	return false
const SMALL_PROP := 1.6
const PROP_NEAR := 40.0
const PROP_PER_METRE := 20.0
const PROP_FADE := 6.0
static func fade_far(root: Node3D) -> void:
	pass
