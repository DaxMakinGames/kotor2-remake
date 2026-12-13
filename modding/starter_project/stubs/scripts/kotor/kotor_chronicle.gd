# A stub of the game's scripts/kotor/kotor_chronicle.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorChronicle
extends RefCounted
const MAX := 300
const SHORT := 52
static func hook_into(mods: KotorMods) -> void:
	pass
static func note(speaker: String, said: String, marks: Array) -> Dictionary:
	return {}
static func note_reply(speaker: String, said: String, side: Dictionary) -> bool:
	return false
static func mark_words(mark: String) -> String:
	return ""
static func short(entry: Dictionary) -> String:
	return ""
static func recall() -> String:
	return ""
