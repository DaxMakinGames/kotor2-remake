# A stub of the game's scripts/kotor/kotor_game_play.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorGamePlay
extends KotorGameState
func weapon_data() -> Dictionary:
	return {}
func forget_item_tables() -> void:
	pass
func item_data(resref: String) -> Dictionary:
	return {}
func flat_damage(resref: String) -> int:
	return 0
func bark_text(string_ref: int) -> String:
	return ""
func weapons_owned() -> Array:
	return []
func weapon_of(n: Node) -> Dictionary:
	return {}
func change_appearance(n: Node3D, appearance: int) -> void:
	pass
func attach_member_weapon(n: Node3D, key: String) -> void:
	pass
func armor_of(resref: String) -> Dictionary:
	return {}
func equipped_weapon_name() -> String:
	return ""
func equip_weapon(resref: String) -> void:
	pass
func put_weapon_in_hand() -> void:
	pass
func equip_armor(resref: String) -> void:
	pass
func next_weapon() -> void:
	pass
func swap_weapon_set() -> void:
	pass
func player_is_acting() -> bool:
	return false
func selected_target() -> Node3D:
	return null
func targets_in_view() -> Array:
	return []
func cycle_target(step := 1) -> void:
	pass
func attack_target() -> Node3D:
	return null
func player_attack() -> void:
	pass
func spawn_test_enemy() -> Node3D:
	return null
func request_transition(module: String, entry_tag: String) -> void:
	pass
func transition_done() -> void:
	pass
func cond(script_name: String, p1 := 0, p2 := 0, p3 := 0, p4 := 0, p5 := 0, s := "") -> bool:
	return false
func act(script_name: String, p1 := 0, p2 := 0, p3 := 0, p4 := 0, p5 := 0, s := "") -> void:
	pass
func fire(script_name: String, owner: Node = null) -> void:
	pass
func join_party(node: Node3D) -> void:
	pass
func join_party_by_tag(tag: String) -> void:
	pass
func leave_party(node: Node3D) -> void:
	pass
func controlling_member() -> bool:
	return false
func control_next() -> void:
	pass
func control(key: String) -> void:
	pass
func return_control() -> void:
	pass
func set_ai_style(who: Variant, style: int) -> void:
	pass
func order_all(order: String) -> void:
	pass
func toggle_hold() -> void:
	pass
func party_attack_target() -> void:
	pass
func can_change_party() -> bool:
	return false
func bench_member(key: String) -> bool:
	return false
func call_up_member(key: String) -> bool:
	return false
func can_select_member(key: String) -> bool:
	return false
func party_templates() -> Array:
	return []
func in_roster(resref: String) -> bool:
	return false
func movie_playing() -> bool:
	return false
