# A stub of the game's scripts/ui/kotor_round_bar.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorRoundBar
extends Control
const BIG := 50.0
const RING := 3.0                    # the sweep's width, just outside the round under way
const RING_GAP := 3.0
const SMALL := 40.0
const GAP := 8.0
const BOTTOM := 18.0                 # from the bottom of the screen
const FADE := 6.0
const ATTACK_ICON := "res://import/kotor/icons/i_attack.png"
const SLOT := Color(0.055, 0.065, 0.085, 0.86)
const EDGE := Color(1, 1, 1, 0.14)
const TRACK := Color(0, 0, 0, 0.55)
const WAITING := Color(1, 1, 1, 0.3)
func follow(who: Node3D) -> void:
	pass
const _NOTHING: Dictionary = {}
const _NONE: Array = []
