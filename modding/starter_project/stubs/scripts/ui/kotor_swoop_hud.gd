# A stub of the game's scripts/ui/kotor_swoop_hud.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorSwoopHud
extends CanvasLayer
const SCENE := "res://scenes/ui/swoop_hud.tscn"
const GEARS := 5
const TOP_SPEED := 210.0           # fifth gear's top, from the race's own scripts
static func open(parent: Node) -> KotorSwoopHud:
	return null
func countdown(text: String) -> void:
	pass
func refresh(delta: float, clock: String, gear: int, speed: float, along: float, length: float, hull: float) -> void:
	pass
