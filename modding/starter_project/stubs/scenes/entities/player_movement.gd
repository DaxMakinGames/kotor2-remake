# A stub of the game's scenes/entities/player_movement.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name PlayerMovement
extends Node
signal locomotion_changed(state: Locomotion)
enum Locomotion { IDLE, WALK, RUN, SPRINT }
var settings: MovementSettings
var body: CharacterBody3D        # defaults to the parent
var camera_rig: Node3D           # "forward" is the way this looks
var input_enabled
static var fly
const FLY_SCALE := 2.0
func reset_speeds() -> void:
	pass
func apply_speeds(walk: float, run: float) -> void:
	pass
