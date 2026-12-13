# A stub of the game's scripts/ui/kotor_cinema_bars.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCinemaBars
extends CanvasLayer
const SHARE := 0.085        # of the screen's height, each bar
const EASE_IN := 0.45
const EASE_OUT := 0.35
const FEATHER := 28.0       # pixels of soft edge on each bar's inner side
const VIGNETTE := 0.55      # how dark the corners go behind a conversation
func frame(top: float, bottom: float) -> void:
	pass
func shown() -> float:
	return 0.0
