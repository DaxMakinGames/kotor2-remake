# A stub of the game's scripts/kotor/kotor_areas.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorAreas
extends RefCounted
const DISCOVER_XP := 40
const MIN_FINDS := 3
const CLEAR_CREDITS := 60          # a level
const CLEAR_PARTS := 2
static func hook_into(mods: KotorMods) -> void:
	pass
static func of(module: String) -> Dictionary:
	return {}
static func came_in(module: String) -> bool:
	return false
static func note_container(module: String, key: String) -> void:
	pass
static func note_total(module: String, what: String, n: int) -> void:
	pass
static func progress(module: String) -> Dictionary:
	return {}
static func check(module: String) -> bool:
	return false
static func words(module: String) -> String:
	return ""
