# A stub of the game's scripts/mods/kotor_ai.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorAI
extends RefCounted
## who to fight: [suggested] is the game's choice (null: it sees no one); [choices] everyone it can see. Return one of
## them, or null to stand down.
func pick_target(_enemy: Node3D, suggested: Node3D, _choices: Array) -> Node3D:
	return null
## this turn's action against [target]: queue one with the helpers and return true, or return false for the game's
func think(_enemy: Node3D, _target: Node3D) -> bool:
	return false
## the Force power to use on [target] from [powers] (ids it can cast now), -1 for none; [suggested] is the game's
func pick_power(_enemy: Node3D, _target: Node3D, _powers: Array, suggested: int) -> int:
	return 0
func attack(enemy: Node3D, target: Node3D, rest := 1.5) -> bool:
	return false
## [where]: a node (followed, stopping [stop_short] metres off) or a Vector3
func move_to(enemy: Node3D, where: Variant, run := true, stop_short := 1.0) -> bool:
	return false
## runs from [threat] to a spot [distance] metres the other way
func flee(enemy: Node3D, threat: Node3D, distance := 8.0) -> bool:
	return false
func cast(enemy: Node3D, power: int, target: Node3D) -> bool:
	return false
func wait(enemy: Node3D, seconds: float) -> bool:
	return false
