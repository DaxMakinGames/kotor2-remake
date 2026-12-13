# A stub of the game's scripts/kotor/kotor_hand_grip.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorHandGrip
extends SkeletonModifier3D
const UPPER := "lbicep_g"
const MIDDLE := "lforearm_g"
const HAND := "lhand_g"
const RIGHT_HAND := "rhand"
const PALM := 0.045             # how far the hand's bone sits from what it holds (the right hand's is on its weapon)
const FULL := 0.12              # nearer to the grip than this the hand is kept on it; by AWAY it's the clip's
const AWAY := 0.22
const EASE := 12.0              # how quickly it takes hold and lets go, a second
const NEAR := 22.0              # further from the camera than this, nobody notices
const NODE := "HandGrip"
var weapon: KotorWeapon
var last_moved
static func ensure(skel: Skeleton3D, w: KotorWeapon) -> void:
	pass
func reach(skel: Skeleton3D, target: Vector3) -> void:
	pass
