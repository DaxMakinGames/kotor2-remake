# A stub of the game's scripts/ui/kotor_portrait_frame.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorPortraitFrame
extends Control
const DOWN_TINT := Color(0.75, 0.35, 0.32, 0.8)
const POP_SECONDS := 0.55
const FLARE_SECONDS := 0.8
const PULSE_SECONDS := 0.8
func show_member(key: String) -> void:
	pass
func show_down(down: bool) -> void:
	pass
func set_level_waiting(waiting: bool, celebrate := false) -> void:
	pass
func show_talk(on: bool) -> void:
	pass
class _TalkMark extends Control:
	const SIZE := Vector2(17, 13)
func cut_corner(cut: float, edge_color := Color(1, 1, 1, 0.35)) -> void:
	pass
