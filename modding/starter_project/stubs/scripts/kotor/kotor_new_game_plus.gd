# A stub of the game's scripts/kotor/kotor_new_game_plus.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorNewGamePlus
extends RefCounted
const MIN_LEVEL := 8
const SCALE_LEVELS := 2
const SCALE_HEALTH := 0.25
const UNIQUE_TIMES := 1.5
const BOUNTY_EXTRA := 25          # percent
const CARRIED := ["player_class", "player_level", "player_xp", "player_abilities", "player_skills", "feats", "spells",
		"player_max_hp", "player_max_force", "player_name", "player_head", "player_prestige", "player_gear",
		"equipped_weapon", "equipped_armor", "inventory", "credits", "item_upgrades", "mastery", "uniques_found", "sim",
		"lessons", "bestiary", "fight_stats", "story_feats", "story_powers", "attack_feats", "power_wheel", "weapon_sets",
		"played_appearance", "_own_self", "character_made", "build_plans"]
static func hook_into(mods: KotorMods) -> void:
	pass
static func scale() -> int:
	return 0
static func can_start_from(info: Dictionary) -> bool:
	return false
static func saves() -> Array:
	return []
static func carry(state: Dictionary) -> Dictionary:
	return {}
static func prepare(path: String) -> Dictionary:
	return {}
static func begin(path: String) -> bool:
	return false
static func apply(carried: Dictionary) -> void:
	pass
