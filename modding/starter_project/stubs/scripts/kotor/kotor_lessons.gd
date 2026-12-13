# A stub of the game's scripts/kotor/kotor_lessons.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorLessons
extends RefCounted
const MARKS_TO_LEARN := 8
const MAX_ACTIVE := 3
const KREIA := 6                     # her NPC number, for her influence
static var LESSONS
static func hook_into(mods: KotorMods) -> void:
	pass
static func check_passed(script_name: String) -> void:
	pass
static func mark(id: String, n := 1, why := "") -> void:
	pass
static func learn(id: String) -> void:
	pass
static func marks(id: String) -> int:
	return 0
static func learned(id: String) -> bool:
	return false
static func active(id: String) -> bool:
	return false
static func set_active(id: String, on: bool) -> bool:
	return false
static func rank() -> int:
	return 0
static func shows(id: String) -> String:
	return ""
static func bonus(who: Node, what: String) -> float:
	return 0.0
static func sum(what: String, is_player: bool, is_companion: bool) -> float:
	return 0.0
