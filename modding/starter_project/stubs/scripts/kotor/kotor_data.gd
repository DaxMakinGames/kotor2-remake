# A stub of the game's scripts/kotor/kotor_data.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorData
extends Node
const PACK_NAME := "kotor2_data.pck"
const ADDON_PREFIX := "kotor2_data_add_"
const PROOF := "res://import/kotor/rules.json"     # present once the data is there
const NEEDED_VERSION := 11                           # raised when the game needs a newer data pack
const VERSION_FILE := "res://import/kotor/data_version.json"
var installed
var source
var problem
func _init() -> void:
	pass
func mount_new() -> bool:
	return false
const BUILDING_FILE := "building.json"
const BUILDING_STALE := 180.0
func still_building() -> Dictionary:
	return {}
static func shared(path: String) -> Variant:
	return null
static func forget_shared() -> void:
	pass
static func pack_places() -> Array:
	return []
static func game_folder() -> String:
	return ""
static func data_version() -> int:
	return 0
