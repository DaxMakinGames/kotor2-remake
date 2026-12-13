# A stub of the game's scripts/vfx/kotor_level_warmup.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorLevelWarmup
const FOV := 150.0                  # wide: half the room in one frame
const TURNS := 4                    # headings round the player
const SETTLE_FRAMES := 4            # the level's own first frames, still behind the loading screen
static var last_ms
static func run(loader: Node3D) -> void:
	pass
