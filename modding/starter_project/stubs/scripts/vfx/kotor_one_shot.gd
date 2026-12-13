# A stub of the game's scripts/vfx/kotor_one_shot.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorOneShot
extends Node3D
var flash_seconds
const POOL_MOST := 8
const POOL := &"pool_key"
const REST := &"rest_turn"
const ENERGY := &"energy"            # on each light: the energy it starts a flash at
static func take(scene: PackedScene, world: Node, key := "") -> KotorOneShot:
	return null
static func kept(scene_path: String) -> int:
	return 0
func play() -> void:
	pass
