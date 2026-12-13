# A stub of the game's scripts/ui/kotor_crafting_ui.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCraftingUI
extends CanvasLayer
const BENCH := "bench"
const LAB := "lab"
const MAKE := 0
const BREAK := 1
const UPGRADE := 2
const TITLES := {BENCH: "Workbench", LAB: "Lab Station"}
var station
var amount
const BLADE_COLOURS := {"Blue": Color(0.35, 0.6, 1.0), "Red": Color(1.0, 0.22, 0.2), "Green": Color(0.3, 1.0, 0.35),
		"Gold": Color(1.0, 0.82, 0.25), "Violet": Color(0.72, 0.35, 1.0), "Orange": Color(1.0, 0.55, 0.15),
		"Silver": Color(0.85, 0.88, 0.95), "White": Color(1.0, 1.0, 1.0), "Bronze": Color(0.85, 0.55, 0.3),
		"Viridian": Color(0.25, 0.85, 0.6), "Heart": Color(0.35, 0.6, 1.0), "Mantle": Color(1.0, 0.22, 0.2)}
func most() -> int:
	return 0
func change_amount(by: int) -> void:
	pass
func junk_here() -> Array:
	return []
func junk_parts() -> int:
	return 0
func break_junk() -> void:
	pass
func upgrade_changes(resref: String, slot_type: int, upgrade: String) -> String:
	return ""
func blade_colour() -> Color:
	return Color()
