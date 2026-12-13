# A stub of the game's scripts/ui/kotor_loading_screen.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorLoadingScreen
extends CanvasLayer
const DIR := "res://import/kotor/loading/"
const FIRST := "default"
const FACE := 48
const STAGES := [[0.0, "Reading the level"], [0.55, "Building the rooms"], [0.7, "Setting out the room"],
		[0.8, "Placing everyone"], [0.95, "Getting ready"]]
var fraction
static var current: KotorLoadingScreen
static func up() -> bool:
	return false
const HOLO_TINT := Color(0.35, 0.55, 0.8, 0.2)
func begin(module: String, party: Array = []) -> void:
	pass
static func stage_of(at: float) -> String:
	return ""
func progress(to: float) -> void:
	pass
