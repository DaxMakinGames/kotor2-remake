# A stub of the game's scripts/ui/kotor_power_wheel.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorPowerWheel
extends Control
const ICON = null
const HOLD_SECONDS := 0.22         # real time; less than this is a tap
const SLOW_TIME := 0.25
const RADIUS := 178.0
const HOLE := 74.0
const POINT_LIMIT := 120.0         # how far the mouse's pointing can wander from the middle
const POINT_DEAD := 24.0
const BACK := Color(0.035, 0.045, 0.06, 0.86)
const PICKED := Color(0.47, 0.72, 1.0, 0.2)        # KotorUiKit.ACCENT, faint
const EDGE := Color(1, 1, 1, 0.07)                  # KotorUiKit.CARD_EDGE
const ACCENT_EDGE := Color(0.47, 0.72, 1.0, 0.85)
const TOO_DEAR := Color(1.0, 0.62, 0.55)            # KotorUiKit.WARN
const RIM := 4.0                                    # the accent's arc on the outside of the one pointed at
var open
func press() -> void:
	pass
func release() -> void:
	pass
func close() -> void:
	pass
