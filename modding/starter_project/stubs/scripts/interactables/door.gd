# A stub of the game's scripts/interactables/door.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
extends Node3D
class_name KotorDoor
var is_open
var locked
var hit_points
var max_hit_points
const CURVED_DEPTH := 2.0     # a door this deep both ways is shaped round something, not a flat slab
const HOSTILE_FACTION := 1    # STANDARD_FACTION_HOSTILE_1
func setup(inst: Dictionary) -> void:
	pass
func restore(open_now: bool, locked_now: bool, hp: int) -> void:
	pass
func reacts_to_hits() -> bool:
	return false
func hides(seconds: float) -> bool:
	return false
func center_position() -> Vector3:
	return Vector3.ZERO
func toggle() -> void:
	pass
func take_hit(damage: int, weapon: Dictionary) -> void:
	pass
func take_blast(damage: int) -> void:
	pass
func blastable() -> bool:
	return false
func set_locked(value: bool) -> void:
	pass
func open_door() -> void:
	pass
