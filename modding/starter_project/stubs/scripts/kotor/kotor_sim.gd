# A stub of the game's scripts/kotor/kotor_sim.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorSim
extends RefCounted
const HOLO := &"sim_holo"
const MODULES := ["003ebo"]
const ANCHORS := ["WP_cargo", "WP_hologram"]        # where the console is, the first found
const SPAWN_NEAR := 3.0
const SPAWN_FAR := 7.0
const BETWEEN := 3.0                                 # seconds between waves
const MEDALS := ["None", "Bronze", "Silver", "Gold"]
static var CHALLENGES
static var POOL
static var running
static func hook_into(mods: KotorMods) -> void:
	pass
static func best(id: String) -> int:
	return 0
static func medal(id: String) -> int:
	return 0
static func open() -> void:
	pass
static func start(id: String) -> bool:
	return false
static func holo_beaten(npc: Node3D) -> void:
	pass
static func score() -> int:
	return 0
static func medal_for(id: String, waves_done: int, seconds: float) -> int:
	return 0
static func finish(won: bool) -> void:
	pass
