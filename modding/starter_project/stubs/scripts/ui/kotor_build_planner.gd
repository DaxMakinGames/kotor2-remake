# A stub of the game's scripts/ui/kotor_build_planner.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorBuildPlanner
extends CanvasLayer
signal finished
const SCENE := "res://scenes/ui/build_planner.tscn"
const LAYER := 47
const DEFAULT_REACH := 20
var key
static func open(host: Node, who: String) -> KotorBuildPlanner:
	return null
