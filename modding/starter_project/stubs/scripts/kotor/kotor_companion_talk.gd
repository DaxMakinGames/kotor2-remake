# A stub of the game's scripts/kotor/kotor_companion_talk.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCompanionTalk
const EVERY := 2.0                   # seconds between looks, per companion
const SEEN := "%s:%s"
static func has_new(who: Node) -> bool:
	return false
static func conversation_of(who: Node) -> String:
	return ""
static func opening_of(conv: String, owner: Node) -> Dictionary:
	return {}
static func is_new(opening: Dictionary) -> bool:
	return false
static func note_started(conv: String, owner: Node) -> void:
	pass
