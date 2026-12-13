# A stub of the game's scripts/kotor/kotor_combos.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCombos
extends RefCounted
const WINDOW := 3.5                  # seconds: the two actions must land this close (about a round)
const LIST := {
	"push_strike": ["Push and Strike", "push", "melee", "A Force push sends them off balance, and a blade finds the gap: +6 damage and +1 per level.", "damage"],
	"stun_finish": ["Stun and Finish", "stun", "hit", "A stunned enemy can't guard: double the follow-up's level in extra damage.", "damage_double"],
	"crossfire": ["Crossfire", "ranged", "ranged", "Two blasters from two sides: the second shot does +1d8.", "dice"],
	"blade_dance": ["Blade Dance", "melee", "melee", "Two blades at once: the enemy's Defense drops by 2 for six seconds.", "defense"],
	"lightning_rod": ["Lightning Rod", "lightning", "melee", "Lightning still crawling over them, a blade grounds it: +2d6 electrical damage.", "shock"],
	"mind_and_blade": ["Mind and Blade", "mind", "hit", "A fearful or bewildered enemy is easy prey: +4 damage, and the fear lasts.", "damage"],
}
const KIND_WORDS := {"push": ["push", "wave", "whirlwind"], "stun": ["stun", "stasis", "hold"], "lightning": ["lightning", "storm", "shock"],
		"mind": ["fear", "horror", "insanity", "affect mind", "dominate"]}
static func hook_into(mods: KotorMods) -> void:
	pass
static func power_kind(id: int) -> String:
	return ""
static func note(who: Node3D, target: Node3D, kind: String) -> void:
	pass
static func find(first_kind: String, second_kind: String) -> String:
	return ""
static func land(id: String, first: Node3D, second: Node3D, target: Node3D) -> void:
	pass
