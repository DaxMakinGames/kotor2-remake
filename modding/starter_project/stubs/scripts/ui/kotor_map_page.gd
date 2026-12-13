# A stub of the game's scripts/ui/kotor_map_page.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorMapPage
extends KotorMenuPage
const DIR := "res://import/kotor/maps/"
const YOU := Color.WHITE
const PARTY := Color(0.65, 0.65, 0.7)
const SEEN_RANGE := 25.0
const POSITIVE_Y := 0
const NEGATIVE_Y := 1
const EXIT := Color(0.55, 0.85, 0.62)
const LOOT := Color(1.0, 0.78, 0.35)
const FOG := Color(0.02, 0.025, 0.035, 0.975)
const FOG_SIZE := 160               # the fog picture's width; stretched with smoothing, so its edges come out soft
func explored_rects(data: Dictionary) -> Array:
	return []
func explored_at(world: Vector3) -> bool:
	return false
static func map_point(world: Vector3, data: Dictionary) -> Vector2:
	return Vector2.ZERO
