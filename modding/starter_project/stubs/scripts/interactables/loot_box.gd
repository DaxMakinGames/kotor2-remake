# A stub of the game's scripts/interactables/loot_box.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorLootBox
const OPENING := "close2open"
const CLOSING := "open2close"
const SHUT := "close"
const OPEN := "open"
static func prepare(node: Node3D, items_left: Array, looted: bool) -> void:
	pass
static func open(node: Node3D, inst: Dictionary) -> void:
	pass
static func closed(node: Node3D, items_left: int) -> void:
	pass
