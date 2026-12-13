# A stub of the game's scripts/kotor/kotor_game_engine.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorGameEngine
extends KotorEngineRules
func note_perceived(who: Node3D, seen: bool) -> void:
	pass
func cast_spell(id: int, script_name: String, caster: Node3D, target: Node3D) -> void:
	pass
func attach_placed_puppets() -> void:
	pass
func use_talent(who: Node3D, t: Talent, target: Variant) -> void:
	pass
func use_item_spell(who: Node3D, id: int, target: Node3D) -> void:
	pass
