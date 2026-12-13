# A stub of the game's scripts/kotor/kotor_puppet.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorPuppet
extends Node
const GROUP := &"puppets"
const SLOT := 2                     # KotorFollower.FORMATION: the spot behind its owner
const KEEP_BACK := 2.4              # metres behind its owner, away from the fight
const THINK_EVERY := 0.4
var owner_node: Node3D
static func attach(puppet: Node3D, owner: Node3D) -> KotorPuppet:
	return null
func doing() -> String:
	return ""
