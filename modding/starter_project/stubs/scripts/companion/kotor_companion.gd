# A stub of the game's scripts/companion/kotor_companion.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCompanion
extends CharacterBody3D
signal model_ready
const SCENE_PATH := "res://scenes/companion/companion.tscn"
var definition: CompanionDefinition
var instance_data
var model_is_ready
var visual: KotorCompanionVisual
var agent: NavigationAgent3D
var follower: KotorFollower
var focus: Marker3D
static func create(def: Dictionary, inst: Dictionary) -> KotorCompanion:
	return null
func get_focus_point() -> Vector3:
	return Vector3.ZERO
static func dump(n: Node, _depth := 0) -> void:
	pass
