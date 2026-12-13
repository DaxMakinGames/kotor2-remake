# A stub of the game's scripts/kotor/kotor_smuggling.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorSmuggling
extends RefCounted
const MAX_CARGO := 2
const OFFERED := 2
const SEARCH_CHANCE := 0.15
const SEARCH_DC := 20
const HUNTERS_PER_CARGO := 0.03
static var GOODS
static func hook_into(mods: KotorMods) -> void:
	pass
static func elsewhere(planet: String) -> Array:
	return []
static func offers(planet: String) -> Array:
	return []
static func cargo() -> Array:
	return []
static func describe(run: Dictionary) -> String:
	return ""
static func planet_name(planet: String) -> String:
	return ""
static func take(planet: String, id: int) -> bool:
	return false
static func dump(id: int) -> void:
	pass
static func deliver_at(planet: String) -> Array:
	return []
static func hunter_bonus() -> float:
	return 0.0
static func search_chance(module: String, run: Dictionary) -> float:
	return 0.0
static func search(run: Dictionary, roll := -1) -> bool:
	return false
