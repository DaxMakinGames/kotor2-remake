# A stub of the game's scripts/ui/kotor_nav.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorNav
extends Node
const RING_LAYER := 102              # over every screen, the conversation's (100) too; hidden under a fade or loading screen
const BAR_LAYER := 101
const GLIDE := 22.0                  # how quickly the highlight catches up (per second, eased)
const SCROLL_SPEED := 1100.0         # pixels a second with the right stick fully over
const STICK_DEAD := 0.3
const BIG := 0.6                     # a control taking more than this share of the screen gets no brackets (a whole panel)
const BAR_MARGIN := 14.0
const SKIP := &"nav_skip"            # meta: never picked or pointed at
const NO_RING := &"nav_no_ring"      # meta: focusable, but drawn without the brackets (the conversation's line)
const ACTIONS_META := &"nav_actions"
const TABS_META := &"nav_tabs"
const PROMPT_AT := &"nav_prompt_at"  # meta: the bar sits at the right end of this control (a page's bottom bar)
const PROMPT_BESIDE := &"nav_prompt_beside"     # meta: the bar sits outside this control's bottom right (a box mid-screen)
const MENU_BUTTONS := {
	&"ui_secondary": [JOY_BUTTON_X, KEY_F], &"ui_details": [JOY_BUTTON_Y, KEY_R],
	&"subtab_prev": [JOY_AXIS_TRIGGER_LEFT, KEY_Z], &"subtab_next": [JOY_AXIS_TRIGGER_RIGHT, KEY_C],
}
const PAGE_KEYS := {&"page_prev": KEY_Q, &"page_next": KEY_E}
const SOUNDS := ["move", "confirm", "back", "error"]
const PAIRED := [&"ui_accept", &"ui_cancel", &"page_prev", &"page_next", &"subtab_prev", &"subtab_next", &"ui_left", &"ui_right"]     # shown on their own or as pairs
static var pointer_hidden
var played: Array[String]
static func add_actions() -> void:
	pass
static func actions(root: Control, map: Dictionary) -> void:
	pass
static func tabs(root: Control, label := "Tabs") -> void:
	pass
static func prompt_at(root: Control, at: Control) -> void:
	pass
static func prompt_beside(root: Control, box: Control) -> void:
	pass
func screen_up() -> bool:
	return false
static func screen_of(c: Control) -> Control:
	return null
func top_screen() -> Control:
	return null
static func focusables(root: Control) -> Array[Control]:
	return []
static func first_focusable(root: Control) -> Control:
	return null
func settle(root: Control, prefer_memory := true, memory: Dictionary = {}) -> void:
	pass
func remembered(root: Control, memory: Dictionary = {}) -> Control:
	return null
func snapshot(root: Control) -> Dictionary:
	return {}
func forget(root: Control) -> void:
	pass
var keyboard_asks
static func steam_keyboard() -> bool:
	return false
static func actions_of(c: Control) -> Dictionary:
	return {}
static func step_segments(root: Control, dir: int) -> bool:
	return false
static func segment_row(root: Control) -> Array[Button]:
	return []
func prompts_for(f: Control) -> Array:
	return []
static func free_spot(host: Control, size: Vector2) -> Vector2:
	return Vector2.ZERO
func bar_words() -> PackedStringArray:
	return PackedStringArray()
var offered: Array
func appear(c: Control) -> void:
	pass
func play(name: String) -> void:
	pass
class Ring extends Control:
	func follow(target: Rect2, shown: bool, delta: float) -> void:
		pass
	func rect() -> Rect2:
		return Rect2()
	func showing() -> bool:
		return false
