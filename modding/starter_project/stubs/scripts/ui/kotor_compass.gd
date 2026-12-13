# A stub of the game's scripts/ui/kotor_compass.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCompass
extends Control
const WIDTH := 560.0
const HEIGHT := 24.0
const SEES := PI * 0.5             # from the middle of the bar to its end
const DOOR_RANGE := 45.0
const LOOT_RANGE := 30.0
const SCAN_EVERY := 0.25
const EDGE_FADE := 0.14
const TICK := Color(1, 1, 1, 0.34)
const LETTER := Color(1, 1, 1, 0.82)
const DOOR := Color(0.72, 0.76, 0.82, 0.8)
const EXIT := Color(1, 1, 1, 1)
const LOOT := Color(1.0, 0.82, 0.45, 0.95)
const NORTHS := {0: Vector3(0, 0, -1), 1: Vector3(0, 0, 1), 2: Vector3(1, 0, 0), 3: Vector3(-1, 0, 0)}   # the map's own "north" column
var marks: Array
const LETTERS: Array[String] = ["N", "", "E", "", "S", "", "W", ""]
func bar_place(direction: Vector3) -> float:
	return 0.0
