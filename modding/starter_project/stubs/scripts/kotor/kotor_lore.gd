# A stub of the game's scripts/kotor/kotor_lore.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorLore
extends RefCounted
const PATH := "res://data/lore.json"
static var extra
static func entries() -> Dictionary:
	return {}
static func forget() -> void:
	pass
static func named_in(text: String) -> Array:
	return []
static func learn_from(text: String) -> Array:
	return []
static func entry(name: String) -> Dictionary:
	return {}
