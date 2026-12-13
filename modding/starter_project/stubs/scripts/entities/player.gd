# A stub of the game's scripts/entities/player.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorPlayer
extends CharacterBody3D
const HUD_SCENES := ["res://scenes/ui/debug_menu.tscn", "res://scenes/ui/pause_menu.tscn", "res://scenes/ui/hud.tscn", "res://scenes/ui/enemy_health.tscn", "res://scenes/ui/inventory.tscn", "res://scenes/ui/menu/character.tscn", "res://scenes/ui/menu/powers.tscn", "res://scenes/ui/menu/party.tscn", "res://scenes/ui/menu/journal.tscn", "res://scenes/ui/menu/map.tscn", "res://scenes/ui/game_over.tscn"]
const FELL_TOO_FAR := 12.0
var use_appearance_speeds
var movement: PlayerMovement
var visual: KotorCharacterVisual
var camera_rig: FollowCameraRig
func teleport_to(pos: Vector3, yaw := 0.0) -> void:
	pass
func set_appearance(new_id: int) -> void:
	pass
func rebuild_body() -> void:
	pass
