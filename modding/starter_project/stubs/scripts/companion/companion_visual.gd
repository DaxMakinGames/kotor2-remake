# A stub of the game's scripts/companion/companion_visual.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCompanionVisual
extends Node3D
signal built
var creature: Node3D
var anim: AnimationPlayer
func build(def: CompanionDefinition, variation: int) -> void:
	pass
func wear_player_body() -> void:
	pass
func wear_own_body() -> void:
	pass
