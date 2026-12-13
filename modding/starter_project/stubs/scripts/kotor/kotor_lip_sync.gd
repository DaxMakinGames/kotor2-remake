# A stub of the game's scripts/kotor/kotor_lip_sync.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorLipSync
extends Node
const CLOSE_SECONDS := 0.15
const LEAD := 0.04                     # the mouth this far ahead of the voice
const SHAPE_OPEN := 3
const SHAPE_HALF := 2
const SHAPE_SHUT := 11
const LEVEL_FLOOR_DB := -42.0          # quieter than this, the mouth is shut
const LEVEL_FULL_DB := -12.0           # louder, wide open
const OPEN_RATE := 22.0
const SHUT_RATE := 12.0
func speak(actor: Node, line: Dictionary, voice: AudioStreamPlayer) -> bool:
	return false
func stop() -> void:
	pass
func is_speaking() -> bool:
	return false
