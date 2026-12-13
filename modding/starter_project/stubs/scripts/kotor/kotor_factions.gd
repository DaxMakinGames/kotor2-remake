# A stub of the game's scripts/kotor/kotor_factions.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorFactions
extends RefCounted
static var FACTIONS
const RANKS := [[-100, "Hated", -10, 0], [-50, "Disliked", -5, 0], [-15, "Neutral", 0, 0], [15, "Liked", 5, 10], [50, "Honoured", 10, 20]]
const KILL := -2
const MOST := 100
static func hook_into(mods: KotorMods) -> void:
	pass
static func add_faction(id: String, name: String, planets: Array = [], tags: Array = []) -> void:
	pass
static func points(id: String) -> int:
	return 0
static func change(id: String, by: int, why := "") -> int:
	return 0
static func rank_of(p: int) -> Array:
	return []
static func rank_name(id: String) -> String:
	return ""
static func faction_of(who: Variant) -> String:
	return ""
static func of_planet(planet: String) -> String:
	return ""
static func price_percent(tag: String) -> int:
	return 0
static func bounty_percent(planet: String) -> int:
	return 0
static func ambush_bonus() -> float:
	return 0.0
