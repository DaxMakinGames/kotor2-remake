# A stub of the game's scripts/kotor/kotor_save.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorSave
extends Resource
const VERSION := 3
var level
var position
var yaw
var version
var saved_at
var played
var mods: Dictionary
var global_numbers: Dictionary
var global_booleans: Dictionary
var global_strings: Dictionary
var global_locations: Dictionary
var locals: Dictionary
var custom_tokens: Dictionary
var journal: Dictionary
var journal_history: Dictionary
var journal_seen: Dictionary
var journal_order: int
var last_quest: String
var datapads: Dictionary
var picked_replies: Dictionary
var conversation_log: Array
var talks_seen: Dictionary
var level_states: Dictionary
var explored: Dictionary
var forfeit_conditions: int
var last_forfeit_violation: int
var transit_disabled: bool
var map_disabled: bool
var player_name: String
var player_head: String
var player_class: int
var player_level: int
var player_xp: int
var player_alignment: int
var player_hp: int
var player_max_hp: int
var player_force: int
var player_max_force: int
var player_shield: float
var player_abilities: Array
var player_skills: Array
var feats: Dictionary
var spells: Dictionary
var player_prestige: Dictionary
var character_made: bool
var equipped_weapon: String
var equipped_armor: String
var player_gear: Dictionary
var weapon_sets: Dictionary
var attack_feats: Dictionary
var respecs: Dictionary
var build_plans: Dictionary
var story_feats: Dictionary
var story_powers: Dictionary
var active_forms: Dictionary
var power_wheel: Dictionary
var quick_selected: Dictionary
var played_npc: int
var played_appearance: int
var roster: Array
var benched: Dictionary
var available_npcs: Dictionary
var unselectable: Dictionary
var member_sheets: Dictionary
var party_hp: Dictionary
var influence: Dictionary
var npc_alignment: Dictionary
var ai_styles: Dictionary
var appearance_changes: Dictionary
var puppets: Dictionary
var puppet_owners: Dictionary
var solo_mode: bool
var inventory: Dictionary
var credits: int
var item_charges: Dictionary
var item_upgrades: Dictionary
var junk: Dictionary
var store_stock: Dictionary
var container_taken: Dictionary
var container_opened: Dictionary
var container_unlocked: Dictionary
var container_added: Dictionary
var planets: Dictionary
var selected_planet: int
var current_planet: int
static func from_state(state: Dictionary) -> KotorSave:
	return null
func to_state() -> Dictionary:
	return {}
