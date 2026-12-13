# A stub of the game's scripts/kotor/kotor_records.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorRecords
extends RefCounted
const REVEAL := {"level": 1, "vitality": 3, "defense": 5, "attack": 5, "saves": 10}    # beaten this many to see it
static func hook_into(mods: KotorMods) -> void:
	pass
static func stats() -> Dictionary:
	return {}
static func note_kill(who: Node3D, killer: Node3D) -> void:
	pass
static func numbers_of(e: Dictionary) -> Array:
	return []
