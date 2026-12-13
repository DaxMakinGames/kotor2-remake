# A stub of the game's scripts/kotor/kotor_tactical_pause.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorTacticalPause
extends CanvasLayer
const LAYER := 25
const LOW_HEALTH := 0.25           # of their most
const RECOVERED := 0.5             # back over this, they can warn again
const CHECK_EVERY := 0.25
var paused
const HOLD := 0.3
var wheel: KotorOrderWheel
func pause(reason := "Paused") -> bool:
	return false
func resume() -> void:
	pass
func open_wheel() -> KotorOrderWheel:
	return null
func fight_started() -> void:
	pass
func ally_down(who: Node) -> void:
	pass
func mine_spotted(mine_name: String) -> void:
	pass
func check_health(fighting: bool) -> void:
	pass
