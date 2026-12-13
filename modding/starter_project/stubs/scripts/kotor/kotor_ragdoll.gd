# A stub of the game's scripts/kotor/kotor_ragdoll.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorRagdoll
const RAGDOLL_LAYER := 1 << 23
const MASK := 2 | KotorEnemyAI.WALL_LAYER
const PARTS := [
	["rootdummy", "torso_g", 0.15, 12.0, 30.0, 20.0],
	["torso_g", "torsoupr_g", 0.15, 10.0, 25.0, 20.0],
	["torsoupr_g", "headhook", 0.17, 12.0, 25.0, 20.0],
	["headhook", "", 0.12, 5.0, 40.0, 40.0],          # the head: its own model hangs from this hook
	["lbicep_g", "lforearm_g", 0.06, 3.0, 70.0, 40.0],
	["lforearm_g", "lhand_g", 0.05, 2.0, 60.0, 20.0],
	["rbicep_g", "rforearm_g", 0.06, 3.0, 70.0, 40.0],
	["rforearm_g", "rhand_g", 0.05, 2.0, 60.0, 20.0],
	["lthigh_g", "lshin_g", 0.08, 8.0, 50.0, 20.0],
	["lshin_g", "lfoot_g", 0.06, 5.0, 60.0, 10.0],
	["rthigh_g", "rshin_g", 0.08, 8.0, 50.0, 20.0],
	["rshin_g", "rfoot_g", 0.06, 5.0, 60.0, 10.0],
]
const NEEDS := ["rootdummy", "torso_g", "torsoupr_g", "lthigh_g", "rthigh_g"]
const META := &"ragdoll"
static var made
static func can(who: Node3D) -> bool:
	return false
static func go_limp(who: Node3D, impulse: Vector3) -> bool:
	return false
