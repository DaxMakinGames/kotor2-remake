# A stub of the game's scripts/kotor/kotor_forms.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorForms
const SABER := "saber"
const FORCE := "force"
const FORMS := {
	258: {"kind": SABER, "name": "Shii-Cho", "attack": 1, "defense": 3, "defense_vs_target": -3},
	259: {"kind": SABER, "name": "Makashi", "attack_vs_saber": 3, "damage": 3, "deflect": -5, "force_saves": 2},
	260: {"kind": SABER, "name": "Soresu", "defense_vs_target": 2, "deflect": 4, "threat": -1},
	261: {"kind": SABER, "name": "Ataru", "defense": -2, "defense_vs_target": 5, "deflect": -4, "threat": 1},
	262: {"kind": SABER, "name": "Shien", "attack": 2, "defense_vs_target": -5, "deflect": 2, "crit_mult": 1},
	263: {"kind": SABER, "name": "Niman", "attack": 1, "defense": 1, "deflect": 1, "force_saves": 1},
	264: {"kind": SABER, "name": "Juyo", "defense": -4, "defense_vs_target": 2, "force_saves": -4, "attacks": 1, "crit_attack": 4},
	265: {"kind": FORCE, "name": "Force Channel", "fp_regen_pct": 50, "force_damage": 3, "force_saves": 2},
	266: {"kind": FORCE, "name": "Force Potency", "force_damage_pct": 30, "fp_cost_pct": 20},
	267: {"kind": FORCE, "name": "Force Affinity", "regen_in_combat": 0.5},
	268: {"kind": FORCE, "name": "Force Mastery", "force_duration_pct": 50, "enemy_force_saves": -2, "force_saves": -4, "fp_cost_pct": 20},
}
const WORDS := {"attack": "%+d to hit", "attack_vs_saber": "%+d to hit against a lightsaber", "damage": "%+d damage",
		"defense": "%+d Defense", "defense_vs_target": "%+d Defense against the one you're fighting",
		"deflect": "%+d to deflect blaster bolts", "threat": "%+d critical range", "crit_mult": "%+d critical multiplier",
		"attacks": "%+d attack a round", "crit_attack": "%+d to confirm a critical",
		"force_saves": "%+d to saves against the Force", "enemy_force_saves": "%+d to enemies' saves against your powers",
		"force_damage": "%+d Force power damage", "force_damage_pct": "%+d%% Force power damage",
		"fp_cost_pct": "%+d%% Force point cost", "fp_regen_pct": "%+d%% Force points back out of a fight",
		"force_duration_pct": "%+d%% to how long your powers last"}
static func numbers(id: int) -> String:
	return ""
static func is_form(power: int) -> bool:
	return false
static func known(key: String, kind: String) -> Array:
	return []
static func active(key: String, kind: String) -> int:
	return 0
static func set_active(key: String, power: int, kind := "") -> void:
	pass
static func bonus(who: Node, what: String, ctx := {}) -> float:
	return 0.0
const EVEN_HANDED := {SABER: 263, FORCE: 265}
static func take_up_for_fight(who: Node) -> void:
	pass
static func force_bonus(key: String, what: String) -> float:
	return 0.0
static func fighting(who: Node) -> Node:
	return null
