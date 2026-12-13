# A stub of the game's scripts/kotor/kotor_foot_plant.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorFootPlant
extends SkeletonModifier3D
const LEGS := [["lthigh_g", "lshin_g", "lfoot_g"], ["rthigh_g", "rshin_g", "rfoot_g"]]
const PELVIS := "pelvis_g"
const T = null
const EASE := 4.0               # how quickly the whole thing comes in and goes (lying down, dying, the option)
const NEAR := 22.0              # further from the camera than this, nobody notices: it's left to the animation
const META := &"foot_plant"
var body: Node3D
static func ensure(player: AnimationPlayer) -> void:
	pass
func apply(skel: Skeleton3D, left: float, right: float) -> void:
	pass
