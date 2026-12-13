# A stub of the game's scripts/kotor/kotor_interactable.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
extends Node3D
class_name KotorInteractable
var kind
var label
var prompt_func
var action
var max_distance
static func attach(owner_node: Node3D, kind_: String, label_: String, action_: Callable,
		local_center := Vector3(0, 1.0, 0), max_distance_ := 3.0,
		prompt_func_ := Callable()) -> KotorInteractable:
	return null
static func local_center(node: Node3D) -> Vector3:
	return Vector3.ZERO
func prompt_text() -> String:
	return ""
func interact(player: Node3D) -> void:
	pass
