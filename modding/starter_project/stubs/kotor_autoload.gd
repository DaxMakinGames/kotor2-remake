# A stub of the game's scripts/kotor/kotor.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
extends KotorGamePlay
func turn_to(node: Node3D, yaw: float) -> void:
	pass
func turn_toward(node: Node3D, point: Vector3) -> void:
	pass
static func stop_turn(node: Node3D) -> void:
	pass
static func facing_of(node: Node3D) -> float:
	return 0.0
static func holds_place(n: Node) -> bool:
	return false
static func on_screen(from: Node, point: Vector3) -> bool:
	return false
func queue_dialogue(conv: String, owner: Node = null) -> void:
	pass
func start_dialogue(conv: String, owner: Node = null) -> bool:
	return false
func talk_to(npc: Node3D, conv: String) -> void:
	pass
func dialogue_resource(conv: String) -> Resource:
	return null
func replies_shown() -> void:
	pass
func on_line(cam_id := -1, speaker_tag := "", listener_tag := "", vo := "",
		fov := 0.0, cam_h := 0.0, tar_h := 0.0, angle := 0, anims := "", fade_type := 0,
		fade_delay := 0.0, fade_length := 0.0, cam_anim := 0) -> void:
	pass
func say_line(text := "") -> void:
	pass
func line_plays_itself() -> bool:
	return false
func beat(seconds: float) -> void:
	pass
func skip_beat() -> void:
	pass
func fade(type: int, delay: float, length: float) -> void:
	pass
func fade_amount() -> float:
	return 0.0
func door_has_story(inst: Dictionary) -> bool:
	return false
func door_refused(door: Node3D, inst: Dictionary) -> void:
	pass
func lock_refused(thing: Node3D, inst: Dictionary, tried: String) -> void:
	pass
func one_liner() -> void:
	pass
func player_hit(damage: int) -> void:
	pass
func game_time() -> float:
	return 0.0
func test_speed() -> float:
	return 0.0
func note_combat() -> void:
	pass
func original_regen(key: String) -> float:
	return 0.0
func revive_player() -> void:
	pass
func all_is_lost() -> void:
	pass
func start_over(scene := "") -> void:
	pass
func restart_level() -> void:
	pass
func begin_scene_reload(scene := "") -> void:
	pass
func play_movie(names: Array) -> bool:
	return false
func movie_playing() -> bool:
	return false
func is_changing_level() -> bool:
	return false
func fill_tokens(text: String) -> String:
	return ""
func log_conversation(speaker: String, text: String, reply := false) -> void:
	pass
func speaker_name() -> String:
	return ""
func line_is_playing() -> bool:
	return false
func cut_line_short() -> void:
	pass
func speak(who: Node3D, voice: String, text: String) -> float:
	return 0.0
func floor_y(pos: Vector3) -> float:
	return 0.0
func feet_y(n: Node3D) -> float:
	return 0.0
func debug_nav() -> void:
	pass
