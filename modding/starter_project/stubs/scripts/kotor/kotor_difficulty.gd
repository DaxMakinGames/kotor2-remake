# A stub of the game's scripts/kotor/kotor_difficulty.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorDifficulty
extends RefCounted
const THINK := {"simple": 1.3, "normal": 1.0, "clever": 0.8}          # their time between decisions
const ABILITY := {"simple": 0.6, "normal": 1.0, "clever": 1.4}        # how often they reach for a power or grenade
const WOUNDED := 4.0                                                   # clever: metres of "nearer" a target at no health
static func hook_into(mods: KotorMods) -> void:
	pass
static func ai() -> String:
	return ""
static func ability_scale() -> float:
	return 0.0
static func loot_credits(worth: int) -> int:
	return 0
