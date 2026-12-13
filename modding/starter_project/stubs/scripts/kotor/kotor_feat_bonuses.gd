# A stub of the game's scripts/kotor/kotor_feat_bonuses.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorFeatBonuses
extends RefCounted
const SAVE_NAMES := ["fortitude", "reflex", "will"]
static func read(rules: Dictionary) -> void:
	pass
static func hook_into(mods: KotorMods) -> void:
	pass
static func total(key: String, what: String) -> int:
	return 0
static func of_node(who: Variant, what: String) -> int:
	return 0
static func skill_bonus(key: String, skill: int) -> int:
	return 0
