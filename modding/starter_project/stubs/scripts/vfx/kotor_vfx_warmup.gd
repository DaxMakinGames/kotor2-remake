# A stub of the game's scripts/vfx/kotor_vfx_warmup.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorVfxWarmup
const FRAMES := 4                  # frames everything stays on screen, so each pipeline is built and used
const AHEAD := 3.0                 # metres in front of the camera: inside its view, so it's really drawn
static func shaders_baked() -> bool:
	return false
static func run(loader: Node) -> void:
	pass
