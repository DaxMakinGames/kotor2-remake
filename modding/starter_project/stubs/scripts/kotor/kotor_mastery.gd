# A stub of the game's scripts/kotor/kotor_mastery.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorMastery
extends RefCounted
const RANKS := [0, 30, 90, 200, 400]                   # points each rank needs
const RANK_NAMES := ["Novice", "Adept", "Expert", "Veteran", "Master"]
const WEAPONS := {"saber": "Lightsabers", "melee": "Melee weapons", "ranged": "Blasters", "unarmed": "Unarmed"}
const WEAPON_ATTACK := [0, 1, 1, 2, 2]                 # by rank
const WEAPON_DAMAGE := [0, 0, 1, 1, 2]
const HIT := 1
const KILL := 3
const CAST := 2
const D20 := ["attack", "attack_vs_saber", "damage", "defense", "defense_vs_target", "deflect", "force_saves", "crit_attack", "force_damage"]
const PERCENT := ["force_damage_pct", "fp_regen_pct", "force_duration_pct"]
static func hook_into(mods: KotorMods) -> void:
	pass
static func weapon_track(who: Node) -> String:
	return ""
static func points(key: String, track: String) -> int:
	return 0
static func rank(key: String, track: String) -> int:
	return 0
static func rank_for(p: int) -> int:
	return 0
static func gain(key: String, track: String, n: int) -> void:
	pass
static func track_name(track: String) -> String:
	return ""
static func weapon_bonus(key: String, what: String) -> int:
	return 0
static func form_value(key: String, id: int, what: String, value: float) -> float:
	return 0.0
static func tracks(key: String) -> Array:
	return []
static func progress_in_rank(p: int) -> float:
	return 0.0
