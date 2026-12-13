# A stub of the game's scripts/ui/kotor_key_cap.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorKeyCap
extends Control
const XBOX_COLOURS := {JOY_BUTTON_A: Color(0.42, 0.76, 0.3), JOY_BUTTON_B: Color(0.88, 0.32, 0.3),
		JOY_BUTTON_X: Color(0.28, 0.55, 0.95), JOY_BUTTON_Y: Color(0.96, 0.78, 0.2)}
const PS_COLOURS := {JOY_BUTTON_A: Color(0.55, 0.7, 1.0), JOY_BUTTON_B: Color(1.0, 0.42, 0.45),
		JOY_BUTTON_X: Color(0.95, 0.55, 0.85), JOY_BUTTON_Y: Color(0.35, 0.85, 0.7)}
const FACE := [JOY_BUTTON_A, JOY_BUTTON_B, JOY_BUTTON_X, JOY_BUTTON_Y]
const DPAD := {JOY_BUTTON_DPAD_UP: Vector2.UP, JOY_BUTTON_DPAD_DOWN: Vector2.DOWN,
		JOY_BUTTON_DPAD_LEFT: Vector2.LEFT, JOY_BUTTON_DPAD_RIGHT: Vector2.RIGHT}
const STICKS := {JOY_BUTTON_LEFT_STICK: "L", JOY_BUTTON_RIGHT_STICK: "R"}
const DARK := Color(0.1, 0.12, 0.15, 0.92)
const EDGE := Color(1, 1, 1, 0.55)
const GAP := 5.0
var action: StringName
var cap_height
var font_size
var preview
