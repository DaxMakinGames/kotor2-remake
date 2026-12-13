# A stub of the game's scripts/kotor/kotor_uniques.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorUniques
extends RefCounted
static var LIST
const BOSS_CHANCE := 0.35          # an enemy two or more levels over the party's leader
const TOUGH_CHANCE := 0.08         # an enemy at the leader's level or above
const CACHE_CHANCE := 0.2
const LEADER_CHANCE := 0.5         # a bounty hunters' leader
static func hook_into(mods: KotorMods) -> void:
	pass
static func chance_for(who: Node3D) -> float:
	return 0.0
static func roll(chance: float, source: String) -> String:
	return ""
static func not_found() -> Array:
	return []
static func give(id: String) -> String:
	return ""
static func is_unique(resref: String) -> bool:
	return false
