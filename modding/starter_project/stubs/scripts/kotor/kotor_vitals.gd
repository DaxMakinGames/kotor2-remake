# A stub of the game's scripts/kotor/kotor_vitals.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorVitals
extends Node
signal health_changed(hp: int, max_hp: int)
signal down_changed(is_down: bool)       ## a companion (or the player) knocked out, or back up
signal died
signal fight_changed(engaged: bool, target: Node3D)
signal faction_changed(faction: int)
const NODE_NAME := &"Vitals"
const NOT_READ := -2147483648            # hp before it's been read from the template
static var fighting: Array
var hp
var down
var dead
var engaged
var fight_target: Node3D
var faction
static func of(n: Node) -> KotorVitals:
	return null
static func peek(n: Node) -> KotorVitals:
	return null
func engage(target: Node3D) -> void:
	pass
