# A stub of the game's scripts/ui/kotor_lock_check.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorLockCheck
extends VBoxContainer
const SCENE := "res://scenes/ui/lock_check.tscn"     # its layout, to arrange in the editor
const TUMBLE := 0.85               # of the whole check: the die spinning
const DIE := 68.0
const GOOD := KotorUiKit.GOOD
const BAD := KotorUiKit.WARN
const GOLD := KotorUiKit.GOLD
func play(check: Dictionary, seconds: float) -> void:
	pass
