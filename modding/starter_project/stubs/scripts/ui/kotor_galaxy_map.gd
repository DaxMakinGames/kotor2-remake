# A stub of the game's scripts/ui/kotor_galaxy_map.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorGalaxyMap
extends CanvasLayer
const SCENE := "res://scenes/ui/galaxy_map.tscn"     # its layout, to arrange in the editor
signal finished(planet: int)
const DIR := "res://import/kotor/galaxy/"
const LAYER := 42
const TRAVEL_SCRIPT := "k_sup_galaxymap"
const DISPLAY := "3D_PlanetDisplay"          # the part of the game's screen the galaxy is drawn in
var here
static func data() -> Dictionary:
	return {}
static func open(host: Node, current_planet: int) -> KotorGalaxyMap:
	return null
static func available(id: int) -> bool:
	return false
static func selectable(id: int) -> bool:
	return false
const MOD_PLANET_BASE := 1000
static func all_planets() -> Array:
	return []
