# A stub of the game's scripts/kotor/kotor_head_turn.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorHeadTurn
extends SkeletonModifier3D
const HEAD_BONE := "head_g"
const BONES := ["headhook", HEAD_BONE]
const SPINE_BONE := "torsoupr_g"
const SPINE_SHARE := 0.3               # of the turn, taken by the upper back
const MAX_YAW := deg_to_rad(55.0)      # left and right
const MAX_PITCH := deg_to_rad(22.0)    # up and down
const EASE_IN := 3.5                   # how quickly the turn comes in and goes, per second
const FOLLOW := 6.0                    # how quickly the head follows a moving face
const EYES := ["eyela", "eyera"]
const EYE_YAW := deg_to_rad(22.0)      # what the eyes add past where the head points
const EYE_PITCH := deg_to_rad(12.0)
const EYE_FOLLOW := 18.0               # the eyes get there first
const PICK_EVERY := 0.3                # seconds between choosing what to look at
const AMBIENT_WEIGHT := 0.85           # a look around turns a little less far than looking at someone talking
const NOTICE_RANGE := 4.0              # someone standing about notices the player this near, in front of them
const NOTICE_ANGLE := deg_to_rad(100.0)
const FOCUS_RANGE := 6.0               # the player looks at what they're about to use this near
const GLANCE_RANGE := 6.0              # a party member glances at the player now and then, this near
const GLANCE_FOR := Vector2(1.5, 3.0)  # seconds a glance lasts, and between glances
const GLANCE_GAP := Vector2(5.0, 10.0)
const NEAR := 25.0                     # further from the camera than this, nobody notices
var target: Node3D                     # whose face to look at in a conversation; null lets the head go back to the animation
var ambient: Node3D                    # what it chose to look at by itself (outside a conversation)
var bone_name
static func look(who: Node3D, at: Node3D) -> void:
	pass
static func release_all(tree: SceneTree) -> void:
	pass
static func ensure(player: AnimationPlayer) -> void:
	pass
