# A stub of the game's scripts/ui/kotor_holo_planet.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorHoloPlanet
extends Control
const HOLO := Color(0.45, 0.78, 1.0)
const LATITUDES := 9
const LONGITUDES := 14
const SEGMENTS := 64
const TURN := 0.12                  # radians a second
const SWING := 0.6                  # the turn rocks this far either side of the mark, so the mark stays in front
const BACK := 0.16                  # how faint the far side's lines are
const FRONT := 0.55
const FLICKER := 0.06
var spin
var mark_lat
var mark_lon
var tilt
var label_at
func seed_from(module: String) -> void:
	pass
func radius() -> float:
	return 0.0
func centre() -> Vector2:
	return Vector2.ZERO
func project(lat: float, lon: float) -> Array:
	return []
func mark() -> Array:
	return []
