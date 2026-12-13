# A stub of the game's scripts/kotor/kotor_combat_clips.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCombatClips
const FEAT_SET := {"critical": 1, "flurry": 2, "power": 3}
const RANKS := ["a", "b", "c"]
const RANK_OF := {8: 0, 19: 1, 81: 2, 11: 0, 91: 1, 53: 2, 28: 0, 17: 1, 83: 2, 31: 0, 20: 1, 77: 2, 29: 0, 18: 1, 82: 2}
const PAIRED := ["g2", "g3"]            # stances with feat and duel clips (f2/c2, f3/c3)
const DUEL_CHANCE := 0.5
const GUN_FEAT := {"sniper": "a3", "blast": "a4"}
static func swing(attacker: Node3D, victim: Node3D, stance: String, feat_id: int, anim: AnimationPlayer, plain: Array) -> Dictionary:
	return {}
static func answer(victim: Node3D, clip: String) -> bool:
	return false
static func of_stance(clip: String, stance: String) -> bool:
	return false
static func dodge(victim: Node3D) -> bool:
	return false
static func deflect(victim: Node3D) -> bool:
	return false
static func stagger_clip(victim: Node3D, anim: AnimationPlayer) -> String:
	return ""
