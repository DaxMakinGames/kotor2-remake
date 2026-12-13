# A stub of the game's scripts/kotor/kotor_roadside.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorRoadside
extends RefCounted
const MIN_LEVEL := 2
const MIN_BETWEEN := 3
const CHANCE := 0.12
const WAIT := [3.0, 7.0]
const NEVER_IN := ["per", "har", "ebo"]
const FOE := &"roadside_foe"
static var EVENTS
static var THUGS
static var force_next
static func hook_into(mods: KotorMods) -> void:
	pass
static func waiting(module: String) -> Array:
	return []
static func chance(module: String) -> float:
	return 0.0
static func show_event(id: String) -> KotorChoiceCard:
	return null
static func can_do(fx: Dictionary) -> bool:
	return false
static func medpac() -> String:
	return ""
static func choose(id: String, label: String, fx: Dictionary) -> void:
	pass
static func apply(fx: Dictionary) -> void:
	pass
static func fight(count: int, pay: int) -> Array:
	return []
static func tr_safe(s: String) -> String:
	return ""
