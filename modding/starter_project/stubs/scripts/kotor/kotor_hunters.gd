# A stub of the game's scripts/kotor/kotor_hunters.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorHunters
extends RefCounted
const MIN_LEVEL := 5
const MIN_BETWEEN := 4
const BASE := 0.04
const PER_LEVEL := 0.008
const PER_ALIGNMENT := 0.0015         # per point from the middle (50)
const PER_BOUNTY := 0.01
const MOST := 0.3
const WAIT := [6.0, 14.0]             # seconds after coming in, so they arrive rather than appear
const NEVER_IN := ["per", "har", "ebo"]
const SPOT_NEAR := 18.0
const SPOT_FAR := 40.0
const LEADER := &"hunter_leader"
static var force_next
static var CREW
const LEADER_NAMES := ["Hunter Leader", "Bounty Hunter Chief"]
static func hook_into(mods: KotorMods) -> void:
	pass
static func tr_safe(s: String) -> String:
	return ""
static func chance(module: String) -> float:
	return 0.0
static func ambush() -> Array:
	return []
