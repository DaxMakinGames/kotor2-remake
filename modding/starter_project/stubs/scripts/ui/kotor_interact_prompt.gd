# A stub of the game's scripts/ui/kotor_interact_prompt.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorInteractPrompt
extends Control
const SCENE := "res://scenes/ui/interact_prompt.tscn"
const KIND_NAMES := {"door": "Door", "talk": "Talk", "terminal": "Terminal", "container": "Search", "use": "Use"}
const NOTICE_SECONDS := 3.5
const NOTICE_PER_WORD := 0.28        # a long hint stays up long enough to read: a quarter second a word more
const NOTICE_MOST_SECONDS := 11.0
const NOTICE_NARROW := 300.0         # the text's width: a short message stays a small pill...
const NOTICE_WIDE := 620.0           # ...a tutorial hint gets room to run on a few lines, not a narrow column
const MOST_OTHERS := 3
const BELOW_MIDDLE := 70.0           # the prompt's top, this far under the middle of the screen
const PROMPT_HEIGHT := 48.0
const CHECK_HEIGHT := 194.0
func show_target(kind: String, text: String, index: int, total: int) -> void:
	pass
func show_others(names: Array) -> void:
	pass
func hide_target() -> void:
	pass
func current_text() -> String:
	return ""
func show_check(check: Dictionary, seconds: float) -> void:
	pass
func is_picking() -> bool:
	return false
func show_notice(text: String) -> void:
	pass
class _Dots extends Control:
	const MOST := 6
	const GAP := 13.0
	var count
	var at
	var key
