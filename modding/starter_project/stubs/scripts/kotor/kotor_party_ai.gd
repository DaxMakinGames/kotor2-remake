# A stub of the game's scripts/kotor/kotor_party_ai.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorPartyAI
extends Node
const THINK_EVERY := 0.4
const AGGRO_RANGE := 15.0        # how far off a companion will pick a fight on its own
const DEFEND_RANGE := 7.0
const LEASH := 20.0              # never fights further than this from the leader
const HEAL_BELOW := 0.35
const HEAL_EVERY := 12.0
const HEAL_AMOUNT := 10          # the basic medpac's own 10, without the skill bonus
const REVIVE_SHARE := 0.25
const ROUND_PAUSE := 1.5
const MEDPAC_PREFIX := "g_i_medeqpmnt"
const REVIVE_REACH := 1.5
const REVIVE_SECONDS := 2.5
const POWER_EVERY := 6.0           # seconds between one companion's powers
const POWER_CHANCE := 0.6          # the rest of the time it's a swing of the weapon
const FORCE_HEAL_BELOW := 0.5
const NOT_RAISED_IN_A_FIGHT := ["HEAL", "CURE", "REVITALIZE", "SIGHT", "BODY"]
const NOT_THROWN := ["SABER", "BREACH", "SUPPRESS", "BEAST"]
const ONLY_ON_THE_LIVING := ["STUN", "TRICK", "CONFUSION", "HORROR", "FEAR", "AFFLICTION", "PLAGUE", "POISON", "WOUND", "SLOW"]
const TACTICS := {
	"heal_at": {"label": "Medpac when hurt", "choices": {"Below 25%": 0.25, "Below 30%": 0.3, "Below 35%": 0.35, "Below 50%": 0.5, "Never": 0.0}, "default": "Below 35%"},
	"style": {"label": "Fighting", "choices": {"Chase enemies": "chase", "Stay back (shoot from here)": "back"}, "default": "Chase enemies"},
	"powers": {"label": "Force powers", "choices": {"Use all": "all", "Healing and buffs only": "support", "None": "none"}, "default": "Use all"},
	"force_keep": {"label": "Force kept back", "choices": {"Spend it all": 0.0, "Keep a quarter": 0.25, "Keep half": 0.5}, "default": "Spend it all"},
	"grenades": {"label": "Grenades", "choices": {"Never": "never", "When outnumbered": "outnumbered", "Freely": "freely"}, "default": "Never"},
}
const ROLES := {
	"Aggressive": {"order": "follow", "heal_at": "Below 25%", "style": "Chase enemies", "powers": "Use all", "force_keep": "Spend it all", "grenades": "Freely"},
	"Defensive": {"order": "defend", "heal_at": "Below 35%", "style": "Chase enemies", "powers": "Use all", "force_keep": "Keep a quarter", "grenades": "When outnumbered"},
	"Ranged": {"order": "follow", "heal_at": "Below 35%", "style": "Stay back (shoot from here)", "powers": "Use all", "force_keep": "Keep a quarter", "grenades": "When outnumbered"},
	"Stationary": {"order": "hold", "heal_at": "Below 35%", "style": "Stay back (shoot from here)", "powers": "Use all", "force_keep": "Keep a quarter", "grenades": "When outnumbered"},
	"Jedi Support": {"order": "follow", "heal_at": "Below 50%", "style": "Stay back (shoot from here)", "powers": "Healing and buffs only", "force_keep": "Keep half", "grenades": "Never"},
	"Passive": {"order": "passive", "heal_at": "Below 50%", "style": "Stay back (shoot from here)", "powers": "None", "force_keep": "Spend it all", "grenades": "Never"},
}
const ROLE_OF_STATE := {9: "Aggressive", 10: "Defensive", 11: "Ranged", 12: "Stationary", 13: "Jedi Support"}
const TOGGLES := {
	"Medpac under 30%": ["heal_at", "Below 30%", "Never"],
	"Grenades": ["grenades", "When outnumbered", "Never"],
	"Force powers": ["powers", "Use all", "None"],
	"Stay back": ["style", "Stay back (shoot from here)", "Chase enemies"],
}
const GRENADE_EVERY := 10.0          # seconds between one companion's grenades
const PARTY_GRENADE_GAP := 5.0       # and between anyone's in the party, so the supply isn't thrown all at once
const OUTNUMBERED := 3               # enemies in the fight
const GRENADE_NEAREST := 3.0         # not at someone they're already trading blows with
static func tactic(member: Node, what: String) -> Variant:
	return null
static func role_of(key: String) -> String:
	return ""
static func set_role(key: String, role: String) -> void:
	pass
static func toggle_on(key: String, toggle: String) -> bool:
	return false
static func set_toggle(key: String, toggle: String, on: bool) -> void:
	pass
