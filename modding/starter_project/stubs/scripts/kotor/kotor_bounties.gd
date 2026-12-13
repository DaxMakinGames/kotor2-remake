# A stub of the game's scripts/kotor/kotor_bounties.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorBounties
extends RefCounted
const BOARDS := {"202tel": "comp_tsf", "301nar": "ComputerPanel"}        # where the boards are: the panel's tag
const AREAS := {"tel": ["203tel", "204tel", "221tel", "222tel"], "nar": ["302nar", "303nar", "305nar", "306nar"]}
const OFFERED := 3
const MAX_TAKEN := 3
const SPOT_NEAR := 25.0           # how far from where the party comes in a contract's targets wait
const SPOT_FAR := 70.0
const TARGET := &"bounty"         # a target's meta: its contract's id
static var GANGS
const MARK_NAMES := ["Vessk the Cutter", "Old Sabba", "Krenn Dral", "Tasha Varn", "Ulmo Rask", "The Quiet Duros", "Jhett Korrin", "Maro Vell"]
static func hook_into(mods: KotorMods) -> void:
	pass
static func offers(planet: String) -> Array:
	return []
static func taken() -> Array:
	return []
static func describe(c: Dictionary) -> String:
	return ""
static func area_name(module: String) -> String:
	return ""
static func reward_text(c: Dictionary) -> String:
	return ""
static func take(planet: String, id: int) -> bool:
	return false
static func abandon(id: int) -> void:
	pass
static func beaten(id: int) -> void:
	pass
static func open_board(planet: String) -> void:
	pass
static func hidden_spot(near: float, far: float) -> Variant:
	return null
static func spawn_from(template: Array, at: Vector3, named := "") -> Node3D:
	return null
static func template_of(folder: String, resref: String) -> Dictionary:
	return {}
static func clean_name(s: String) -> String:
	return ""
static func toughen(npc: Node3D, hp_times: float, plus: int) -> void:
	pass
