# A stub of the game's scripts/kotor/kotor_data_check.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorDataCheck
const FLAG := "--check-data"
const LEVEL_FILES := ["rooms.json", "materials.json", "templates.json", "walkmesh.json", "instances.json", "entry.json"]
const BASE := "res://import/kotor/"
static func wanted() -> bool:
	return false
static func run(levels: Array) -> Dictionary:
	return {}
