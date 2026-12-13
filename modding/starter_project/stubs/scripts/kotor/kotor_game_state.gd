# A stub of the game's scripts/kotor/kotor_game_state.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorGameState
extends Node
signal inventory_changed
signal notice(text: String)        # a short message for the player (KotorInteractPrompt shows it)
signal combat_logged(simple: String, dice: String, kind: String)   # a line for the HUD's combat log (KotorCombat.log_line)
signal lock_picking(seconds: float)  # someone is working a lock: the prompt shows how long
signal lock_rolled(check: Dictionary, seconds: float)   # the lock check's numbers, played out on screen (KotorLockCheck)
signal transition_requested(module: String, entry_tag: String)
signal credits_changed(credits: int)
signal game_over
signal journal_updated(tag: String)
signal influence_changed(npc: int, influence: int, amount: int)
signal dialogue_changed(active: bool)   # a conversation started or ended: what waits on one wakes then, not every frame
signal ui_changed(open: bool)           # a menu over the game opened or closed
signal prompts_changed              # pad <-> keys, another pad family, or the Button prompts option: redraw prompts
signal duel_rules_changed               # forfeit_conditions or player_restricted set (the duel card shows them)
signal alignment_changed(who: String, alignment: int, amount: int)    # who: "player" or a companion's template
const DIALOGUE_DIR := "res://import/kotor/dialogue/"
const VOICE_DIR := "res://import/kotor/voices/"
const DEFAULT_ACTIONS := {
	&"move_forward": [KEY_W, KEY_UP],
	&"move_back": [KEY_S, KEY_DOWN],
	&"move_left": [KEY_A, KEY_LEFT],
	&"move_right": [KEY_D, KEY_RIGHT],
	&"walk": [KEY_CTRL],
	&"sprint": [KEY_SHIFT],
	&"interact": [KEY_E],
	&"cycle_target": [KEY_Q],
	&"attack": [KEY_F],
	&"next_weapon": [KEY_R],
	&"swap_weapons": [KEY_Z],
	&"inventory": [KEY_I],
	&"target_next": [KEY_TAB],
	&"menu_character": [KEY_C],
	&"menu_party": [KEY_P],
	&"menu_powers": [KEY_O],
	&"use_medpac": [KEY_1],
	&"use_shield": [KEY_2],
	&"use_grenade": [KEY_G],
	&"use_power": [KEY_X],
	&"toggle_stealth": [KEY_T],
	&"control_next": [KEY_V],
	&"party_attack": [KEY_B],
	&"party_hold": [KEY_H],
	&"menu_journal": [KEY_L],
	&"menu_map": [KEY_M],
	&"quicksave": [KEY_F5],
	&"conversation_log": [KEY_K],
	&"tactical_pause": [KEY_SPACE],
	&"dodge": [KEY_ALT],
	&"block": [KEY_CAPSLOCK],
	&"quickload": [KEY_F9],
}
const VIEW_FAR := 500.0        # how far the cameras draw, at least; a level reaching further sets view_far (room_loader)
const VIEW_FAR_MOST := 8000.0
var view_far
var party: Array
var party_slots
var roster: Array
const OWN_PARTS := {"res://scripts/kotor/kotor_settings.gd": "Settings", "res://scripts/kotor/kotor_sounds.gd": "Sounds",
		"res://scripts/kotor/kotor_audio_director.gd": "Audio", "res://scripts/kotor/kotor_party_ai.gd": "PartyAI", "res://scripts/kotor/kotor_world_events.gd": "Events", "res://scripts/kotor/kotor_turret.gd": "Turret", "res://scripts/kotor/kotor_swoop.gd": "Swoop", "res://scripts/kotor/kotor_traps.gd": "Traps", "res://scripts/kotor/kotor_stealth.gd": "Stealth", "res://scripts/kotor/kotor_party_barks.gd": "Barks",
		"res://scripts/kotor/kotor_checkpoint.gd": "Checkpoint", "res://scripts/kotor/kotor_stats.gd": "Stats", "res://scripts/kotor/kotor_quick_items.gd": "Quick", "res://scripts/kotor/kotor_world_state.gd": "World", "res://scripts/kotor/kotor_force.gd": "Force", "res://scripts/kotor/kotor_encounters.gd": "Encounters", "res://scripts/kotor/kotor_crafting.gd": "Crafting", "res://scripts/mods/kotor_mods.gd": "Mods", "res://scripts/ui/kotor_cinema_bars.gd": "CinemaBars", "res://scripts/kotor/kotor_fidgets.gd": "Fidgets", "res://scripts/kotor/kotor_detail.gd": "Detail", "res://scripts/kotor/kotor_caches.gd": "Caches", "res://scripts/kotor/kotor_echoes.gd": "Echoes", "res://scripts/ui/kotor_nav.gd": "Nav", "res://scripts/kotor/kotor_frame_keeper.gd": "Frames", "res://scripts/kotor/kotor_guard.gd": "Guard"}
const MOVIE_SCENE := "res://scenes/ui/movie_player.tscn"
const CAMERA_PATHS := "res://import/kotor/world_audio/%s_camera_paths.json"
const CUT_FIRST_NUMBER := {1400: "l", 1200: "w", 1000: ""}     # the conversation file's numbering of camera clips
const SHIELD_MAX := 20.0
const SHIELD_DELAY := 5.0          # seconds after the last hit before it recharges
const SHIELD_RATE := 5.0           # per second
const REGEN_DELAY := 5.0           # seconds with no fighting at all
const REGEN_RATE := 2.0
const REVIVE_SHARE := 0.3
const MAX_PAUSE := 12.0            # no script holds a conversation longer than this
const TALK_CLIP := "tlknorm"
const LISTEN_CLIP := "listen"     # the one being spoken to, as the original: weight shifts, a nod, attention
const CUTSCENE_CLIP := "cut"
const TRANSITION_HOLD := 0.5
const T3_LEVEL := "106per"         # T3's own stretch of the story
const T3_ROUTE := ["106per", "103per"]  # where T3 goes before it's over: the hangar, then the fuel depot
const T3_INDEX := 8
const T3_SECTION_OVER := "105per_t3_end"   # a_101perjump sets this
const STAGE_HOLD_MAX := 10.0       # no staged move or clip holds a conversation longer than this
const STAGE_HOLD_QUIET := 0.6
const STAGE_HOLD_END := 3.0
const COMM_HINT_CONV := "101atton"
const COMM_HINT_LEVEL := "101per"
const COMM_HINT_GLOBAL := "101PER_Know_Adm_Code"
const COMM_HINT := "Use the Administration Computer to reach the comm"
const PARTY_LIMIT := 2             # beside the player, as in the original
const STAND_IN_NAME := "You"
const CONVERSATION_SCRIPTS := "k_hen_"
const SCRIPT_DATA := "res://import/kotor/script_data.json"
const SCREEN_OVERLAY := "res://scenes/ui/parts/screen_overlay.tscn"
const TARGET_RANGE := 25.0         # past this a target is dropped
const DOOR_TARGET_RANGE := 6.0
const DEBUG_COMPANIONS := [["Atton", "p_atton"], ["Kreia", "p_kreia"], ["T3M4", "p_t3m4"]]
var in_dialogue
var ui_open
var overrides
var global_numbers
var global_booleans
var locals
var influence
var active_forms
var npc_alignment
var journal
var journal_history
var journal_seen
var journal_order
var datapads
var custom_tokens
var global_strings
var player_hp
const PLAYER_HP := 50              # only until begin_character works out the real number
var player_max_hp
var equipped_weapon
var equipped_armor
var target: Node3D
var sounds: Node                   # kotor_sounds.gd
var settings: Node                 # kotor_settings.gd
var audio: Node                    # kotor_audio_director.gd
var checkpoint: Node               # kotor_checkpoint.gd
var events: Node
var encounters: Node
var turret: Node
var stats: Node                    # kotor_stats.gd
var quick: Node                    # kotor_quick_items.gd
var seconds_played
var world: Node                    # kotor_world_state.gd
var force: Node                    # kotor_force.gd
var player_name
var player_head
var character_made
var ai_styles
var stand_in: Node3D
var level_states
var party_hp
var god_mode
var one_hit_kills
var player_shield
var player_xp
var player_level
var credits
var store_stock
var planets
var selected_planet
var current_planet
var area_unescapable
var transit_disabled
var junk
var new_items
var power_wheel
var weapon_sets
var build_plans
var bestiary
var fight_stats
var caches_found
var echoes_found
var combos_found
var swoop_upgrades
var mastery
var uniques_found
var bounties
var hunters
var store_state
var factions
var lessons
var smuggling
var roadside
var sim
var areas
var chronicle: Array
var ng_plus
var lore_found
var respecs
var story_feats
var story_powers
var attack_feats
var talks_seen
var map_disabled
var last_disturbed_item
var puppets
var global_locations
var puppet_owners
var player_prestige
var player_class
var player_gear
var member_sheets
var benched
var unselectable
var quick_selected
var item_charges
var energy_shield
var energy_shield_max
var energy_shield_ends
var player_alignment
var player_force
var last_quest
var picked_replies
var conversation_log: Array
var explored
const CONVERSATION_LOG_LINES := 300
var player_max_force
var feats
var spells
var available_npcs
var regen_disabled
var forfeit_conditions
var last_forfeit_violation
var solo_mode
var keep_stealth_in_dialog
var player_restricted
var debug_markers
var played_npc
var played_appearance
var placeable_camera
var hits_taken
var lines_started
var conversation_paused
const REFUSED := &"refused_entry"  # a locked door that's told you so, until you've walked away
var bark_waits
var bark_mode
var revive_used
var in_beat
var no_beats
var last_attacker: Node3D
var last_weapon
var player_skills
var player_abilities
var objects
var inventory
var container_taken
var container_opened
var container_unlocked
var appearance_changes
var item_upgrades
var container_added
var active_container
var active_container_node: Node
var static_cameras
var level_scripts
var module_events
var current_module
var tactical: KotorTacticalPause       # Space, and the auto-pause options               # the level being played, for bug reports (KotorBuild)
var creature_factory
var creature_spawner
var instance_spawner
var party_placer
var dialogue_owner: Node
var current_conv
const PAUSE_HIDE_AFTER := 0.35
const BALLOON_FADE := 0.3
const STYLE_ORDERS := {8: "hold", 10: "defend", 12: "hold"}
const ORDERS := {"follow": "Follow and fight", "defend": "Stay close, defend me", "hold": "Hold position", "passive": "Stay out of fights"}
const SCENE_PLACED := &"scene_placed"
const TURN_SECONDS := 0.3
const FACING_GOAL := &"facing_goal"
const _TURN_TWEEN := &"turn_tween"
const STUNT_PLACED := &"stunt_placed"
const ON_SCREEN_REACH := 45.0      # metres: past this a pop is too small to see
var locks: Resource
const RECORDING_BUS := &"Recording"
const SKIP := 0.3
const SKIP_CUT := 0.6
const STATIC_SECONDS := 2.5
var mod_scenes
func input_locked() -> bool:
	return false
func minigame_active() -> bool:
	return false
func hud_hidden() -> bool:
	return false
func no_clicks_for(seconds: float) -> void:
	pass
func script_data() -> Dictionary:
	return {}
func video_effect(id: int) -> void:
	pass
const NPC_TEMPLATES := {0: "p_atton", 1: "p_baodur", 2: "p_mand", 3: "p_g0t0", 4: "p_handmaiden", 5: "p_hk47", 6: "p_kreia",
		7: "p_mira", 8: "p_t3m4", 9: "p_visas", 10: "p_hanharr", 11: "p_disciple"}
func npc_template(index: int) -> String:
	return ""
func switch_player(index: int) -> void:
	pass
func played_name_tag() -> String:
	return ""
func played_name() -> String:
	return ""
func settle_played_character(module: String) -> void:
	pass
func t3_blocks(module: String) -> bool:
	return false
func give_xp(amount: int, ctx := {"source": "story"}) -> void:
	pass
func shift_alignment(amount: int) -> void:
	pass
const INFLUENCE_START := 50
func influence_of(npc: int) -> int:
	return 0
func change_influence(npc: int, amount: int) -> void:
	pass
func set_influence(npc: int, value: int) -> void:
	pass
func npc_name(npc: int) -> String:
	return ""
func alignment_of_npc(template: String) -> int:
	return 0
func shift_npc_alignment(template: String, amount: int) -> void:
	pass
func heal(who: Node3D, amount: int) -> void:
	pass
func resurrect(who: Node3D) -> void:
	pass
const ROOM_ANIM_BLEND := 0.6
func play_room_animation(room: String, number: int) -> void:
	pass
func set_level(scripts_path: String) -> void:
	pass
func fire_module_events(owner: Node = null) -> void:
	pass
func companion_def_for(inst: Dictionary) -> Variant:
	return null
func companion_def_by_appearance(appearance_id: int) -> Variant:
	return null
func register_object(tag: String, node: Node) -> void:
	pass
func get_objects(tag: String) -> Array:
	return []
func create_creature(resref: String, waypoint_tag: String) -> Node3D:
	return null
func set_global(global_name: String, value: int) -> void:
	pass
func get_global(global_name: String, default_value := 0) -> int:
	return 0
func set_global_bool(global_name: String, value: bool) -> void:
	pass
func get_global_bool(global_name: String) -> bool:
	return false
func get_local(n: Variant, kind: String, index: int) -> int:
	return 0
func set_local(n: Variant, kind: String, index: int, value: int) -> void:
	pass
func skill_rank(skill: int, who: Variant) -> int:
	return 0
func ability_score(who: Variant, ability: int) -> int:
	return 0
func item_with_tag(tag: String) -> String:
	return ""
func container_key(inst: Dictionary) -> String:
	return ""
func add_to_container(node: Node, resref: String, count := 1) -> void:
	pass
func begin_container(inst: Dictionary, node: Node) -> void:
	pass
func end_container(items_left := 0) -> void:
	pass
func is_credits(item_resref: String) -> bool:
	return false
func add_item(item_resref: String, item_name: String, count := 1, item_tag := "", description := "", kind := "") -> void:
	pass
func remove_item(item_resref: String, count := 1) -> void:
	pass
func fire(script_name: String, owner: Node = null) -> void:
	pass
func revive_player() -> void:
	pass
func game_time() -> float:
	return 0.0
