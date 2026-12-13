# A stub of the game's scripts/vfx/kotor_swoop_fx.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorSwoopFx
extends Node3D
const PLUME = null
const SHIELD = null
const JETS := ["lmg_jet01", "lmg_jet02"]         # the model's own exhaust meshes's textures
const ENGINES := [
	{"at": Vector3(1.24, 1.12, 0.57), "radius": 0.26},
	{"at": Vector3(-1.23, 1.12, 0.57), "radius": 0.26},
	{"at": Vector3(0.0, 1.62, 0.89), "radius": 0.2},
]
const BLUE := Color(0.3, 0.6, 1.0)
const TOP := 210.0                  # fifth gear's top speed
static func add_to(model: Node3D) -> KotorSwoopFx:
	return null
func drive(speed: float, grounded: bool, delta: float) -> void:
	pass
func hit() -> void:
	pass
