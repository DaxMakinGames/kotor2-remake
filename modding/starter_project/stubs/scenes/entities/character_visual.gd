# A stub of the game's scenes/entities/character_visual.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCharacterVisual
extends Node3D
signal model_ready(walk_speed: float, run_speed: float)
const ANIMS := {
	PlayerMovement.Locomotion.IDLE: &"pause1",
	PlayerMovement.Locomotion.WALK: &"walk",
	PlayerMovement.Locomotion.RUN: &"run",
	PlayerMovement.Locomotion.SPRINT: &"run",
}
const SPRINT_ANIM_SPEED := 1.35
const FALLBACK_CLIPS := {
	PlayerMovement.Locomotion.IDLE: [&"pause1", &"pause2", &"ready"],
	PlayerMovement.Locomotion.WALK: [&"run"],
	PlayerMovement.Locomotion.RUN: [&"walk"],
	PlayerMovement.Locomotion.SPRINT: [&"walk"],
}
var appearance_id
var yaw_offset_deg
var collision_shape: CollisionShape3D   # used to put the feet on the bottom of the capsule
var use_player_preset
func get_character() -> Node3D:
	return null
func build() -> void:
	pass
func set_appearance(new_id: int) -> void:
	pass
func play(state: PlayerMovement.Locomotion) -> void:
	pass
