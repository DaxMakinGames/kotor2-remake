# A stub of the game's scripts/kotor/kotor_enemy_ai.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorEnemyAI
extends Node
const EYE_HEIGHT := 1.2
const WALL_LAYER := 8
const SIGHT_STEP := 0.5         # how often the line of sight checks for floor
const MAX_FLOOR_STEP := 1.2     # a bigger drop between two checks means a wall or a shaft
const DOOR_HALF_WIDTH := 1.6
const GUN_BONE := "rbullet"
static var T: KotorTuning
const META_DUE := &"ai_due"             # on each enemy: when it thinks next (game time)
func cast_something(enemy: Node3D, target: Node3D, known: Array) -> bool:
	return false
func throw_something(enemy: Node3D, target: Node3D, carried: Array) -> bool:
	return false
const STICK := 2.5
const FINISH := 4.0
const RANGED_NEAR := 0.4
const CROWDED := 1.2
static func target_score(enemy: Node3D, who: Node3D, current: Node3D, ranged: bool, crowd: Dictionary = {}) -> float:
	return 0.0
static func check_stuck(enemy: Node3D, q: KotorActionQueue) -> void:
	pass
static func sees(from_node: Node3D, to_node: Node3D, doors: Array) -> bool:
	return false
