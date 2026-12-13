# A stub of the game's scripts/kotor/kotor_translations.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorTranslations
extends RefCounted
const DIR := "res://translations/"
const AUTOMATIC := "Automatic"
static func load_all() -> void:
	pass
static func languages() -> Array[String]:
	return []
static func apply(language: String) -> void:
	pass
static func name_of(code: String) -> String:
	return ""
static func read_po(path: String) -> Translation:
	return null
