# A stub of the game's scripts/kotor/kotor_gamepad.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorGamepad
const STICK_DEADZONE := 0.2
const BUTTONS := {
	&"interact": JOY_BUTTON_A, &"attack": JOY_BUTTON_X, &"use_power": JOY_BUTTON_Y,
	&"target_next": JOY_BUTTON_LEFT_SHOULDER, &"cycle_target": JOY_BUTTON_RIGHT_SHOULDER,
	&"page_prev": JOY_BUTTON_LEFT_SHOULDER, &"page_next": JOY_BUTTON_RIGHT_SHOULDER,
	&"use_medpac": JOY_BUTTON_DPAD_UP, &"use_shield": JOY_BUTTON_DPAD_DOWN, &"use_grenade": JOY_BUTTON_DPAD_LEFT,
	&"inventory": JOY_BUTTON_BACK, &"pause": JOY_BUTTON_START,
	&"conversation_log": JOY_BUTTON_Y,
	&"tactical_pause": JOY_BUTTON_B,          # in play; in menus B is Back       # only listened for in a conversation, where Y has nothing else to do
}
const TAP_OR_HOLD := {
	JOY_BUTTON_LEFT_STICK: [&"control_next", &"toggle_stealth"],
	JOY_BUTTON_RIGHT_STICK: [&"party_attack", &"party_hold"],
	JOY_BUTTON_DPAD_RIGHT: [&"next_weapon", &"swap_weapons"],
}
const HOLD_SECONDS := 0.45
const CONTEXT_PAD := {&"dodge": "Tap RT", &"block": "LT in a fight"}
const AXES := {               # action -> [axis, direction]
	&"move_forward": [JOY_AXIS_LEFT_Y, -1.0], &"move_back": [JOY_AXIS_LEFT_Y, 1.0],
	&"move_left": [JOY_AXIS_LEFT_X, -1.0], &"move_right": [JOY_AXIS_LEFT_X, 1.0],
	&"look_left": [JOY_AXIS_RIGHT_X, -1.0], &"look_right": [JOY_AXIS_RIGHT_X, 1.0],
	&"look_up": [JOY_AXIS_RIGHT_Y, -1.0], &"look_down": [JOY_AXIS_RIGHT_Y, 1.0],
	&"walk": [JOY_AXIS_TRIGGER_LEFT, 1.0], &"sprint": [JOY_AXIS_TRIGGER_RIGHT, 1.0],
}
const BUTTON_NAMES := {
	JOY_BUTTON_A: "A", JOY_BUTTON_B: "B", JOY_BUTTON_X: "X", JOY_BUTTON_Y: "Y",
	JOY_BUTTON_LEFT_SHOULDER: "LB", JOY_BUTTON_RIGHT_SHOULDER: "RB", JOY_BUTTON_BACK: "View", JOY_BUTTON_START: "Start",
	JOY_BUTTON_LEFT_STICK: "L3", JOY_BUTTON_RIGHT_STICK: "R3", JOY_BUTTON_DPAD_UP: "D-pad up",
	JOY_BUTTON_DPAD_DOWN: "D-pad down", JOY_BUTTON_DPAD_LEFT: "D-pad left", JOY_BUTTON_DPAD_RIGHT: "D-pad right",
}
const AXIS_NAMES := {JOY_AXIS_TRIGGER_LEFT: "LT", JOY_AXIS_TRIGGER_RIGHT: "RT", JOY_AXIS_LEFT_X: "Left stick",
		JOY_AXIS_LEFT_Y: "Left stick", JOY_AXIS_RIGHT_X: "Right stick", JOY_AXIS_RIGHT_Y: "Right stick"}
const FAMILY_NAMES := {
	"playstation": {JOY_BUTTON_A: "Cross", JOY_BUTTON_B: "Circle", JOY_BUTTON_X: "Square", JOY_BUTTON_Y: "Triangle",
		JOY_BUTTON_LEFT_SHOULDER: "L1", JOY_BUTTON_RIGHT_SHOULDER: "R1", JOY_BUTTON_BACK: "Create", JOY_BUTTON_START: "Options"},
	"nintendo": {JOY_BUTTON_A: "B", JOY_BUTTON_B: "A", JOY_BUTTON_X: "Y", JOY_BUTTON_Y: "X",
		JOY_BUTTON_LEFT_SHOULDER: "L", JOY_BUTTON_RIGHT_SHOULDER: "R", JOY_BUTTON_BACK: "−", JOY_BUTTON_START: "+"},
	"deck": {JOY_BUTTON_LEFT_SHOULDER: "L1", JOY_BUTTON_RIGHT_SHOULDER: "R1", JOY_BUTTON_BACK: "View", JOY_BUTTON_START: "Menu"},
}
const FAMILY_AXES := {
	"playstation": {JOY_AXIS_TRIGGER_LEFT: "L2", JOY_AXIS_TRIGGER_RIGHT: "R2"},
	"nintendo": {JOY_AXIS_TRIGGER_LEFT: "ZL", JOY_AXIS_TRIGGER_RIGHT: "ZR"},
	"deck": {JOY_AXIS_TRIGGER_LEFT: "L2", JOY_AXIS_TRIGGER_RIGHT: "R2"},
}
const FAMILIES := ["Automatic", "Xbox", "PlayStation", "Nintendo", "Steam Deck", "Keyboard"]
static var using_pad
static var last_pad
static var stamp
static var pairs: Dictionary
static func setup() -> void:
	pass
static func button_name(action: StringName) -> String:
	return ""
static func binding(action: StringName) -> Dictionary:
	return {}
static func name_of(b: Dictionary) -> String:
	return ""
static func family() -> String:
	return ""
static func family_of_name(pad: String) -> String:
	return ""
static func bump() -> void:
	pass
static func shows_pad() -> bool:
	return false
static func notice_input(event: InputEvent) -> void:
	pass
static func rumble(strength := 0.5, seconds := 0.2) -> void:
	pass
static func stick_click(event: InputEvent, playing: bool) -> bool:
	return false
static func tick(delta: float) -> void:
	pass
static func button_of(action: StringName) -> int:
	return 0
static func set_button(action: StringName, button: int) -> void:
	pass
static func reset_buttons() -> void:
	pass
