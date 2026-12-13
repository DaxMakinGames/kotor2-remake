# A stub of the game's scripts/kotor/kotor_class_identity.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorClassIdentity
extends RefCounted
const OF_CLASS := {0: "veteran", 1: "evasive", 2: "opportunist", 3: "bulwark", 4: "focus", 5: "resolve",
		11: "bulwark", 12: "focus", 13: "resolve", 14: "bulwark", 15: "focus", 16: "resolve"}
const PRESTIGE := [11, 12, 13, 14, 15, 16]
static var SIGNATURES
const STRONGER := {"force_cost": 0.8, "parry_window": 2.5}
static func hook_into(mods: KotorMods) -> void:
	pass
static func of_key(key: String) -> String:
	return ""
static func of(who: Variant) -> String:
	return ""
static func value(who: Variant, what: String, otherwise: float) -> float:
	return 0.0
static func value_for_key(key: String, what: String, otherwise: float) -> float:
	return 0.0
static func bonus(who: Node, what: String) -> float:
	return 0.0
static func name_of(key: String) -> String:
	return ""
static func shows_of(key: String) -> String:
	return ""
