# A stub of the game's scripts/kotor/kotor_combat.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCombat
const STANCES := KotorWeapon.STANCES      # weaponwield in baseitems.2da -> animation prefix (the weapon's kind decides)
const GUN_REACH := 12.0                  # stand-in until weapons use their real ranges
const MUZZLE_OFFSET := Vector3(-0.76, -0.02, -0.02)    # from a droid's gun part to the end of its barrel
const UNARMED := "g8"
const BUILT_IN_GUN := "b8"               # a creature's own gun, for anything out of arm's reach
const CLOSE_QUARTERS := 2.0
const UNARMED_DIE := 3
const HIT_POINT := 0.45                  # how far through the swing the blow lands, for a clip that doesn't mark it
const ATTACK_BONUS := 4
const DEFENSE := 10
const DEFAULT_HP := 10
const DOOR_TORCH_PROPERTY := 64          # the item property a_plasmachk looks for
const ATTACK_RANGE := 2.6
const WRECK_BURNS_FOR := 8.0
const FIGHT_STANCES := ["ready", "g8r1"]
const LYING := &"lying_pose"             # a body that isn't up, and the clip that keeps it down
const FAKE_COMBAT := &"fake_combat"      # a script has this character standing ready, with no fight going on
const LOCK := &"anim_locked"             # while set, movement code leaves the character's animation alone
const NEUTRAL := 5
const BLUDGEONING_DAMAGE := 1
const SLASHING_DAMAGE := 4
const UNIVERSAL_DAMAGE := 8
const BLASTER_DAMAGE := 4096
const DEFLECT_CHANCE := 0.25       # Force Deflection against a bolt; Force Redirection adds to it
const REDIRECT_EXTRA := 0.15
const DEFLECT_POWER := 162
const REDIRECT_POWER := 163
const ENEMY_FACTIONS := [1, 3, 6, 7, 13, 14, 18, 19, 20]
const FRIEND_FACTIONS := [2, 4, 8, 23]
static func held_weapon(n: Node) -> Dictionary:
	return {}
static func stance_of(n: Node) -> String:
	return ""
static func idle_clip(n: Node) -> String:
	return ""
static func rest_clip(n: Node) -> String:
	return ""
static func ready_clip(n: Node) -> String:
	return ""
static func flourish_clip(n: Node) -> String:
	return ""
const DRAWING := &"drawing"
static func draw_weapon(n: Node3D) -> void:
	pass
static func cut_draw(n: Node3D) -> void:
	pass
static func power_weapon(n: Node, on: bool) -> void:
	pass
static func play_once(who: Node3D, clip: String, speed := 1.0) -> void:
	pass
static func is_ranged(n: Node) -> bool:
	return false
static func faction_of(n: Node) -> int:
	return 0
static func set_faction(n: Node, faction: int) -> void:
	pass
static func reputation(n: Node) -> int:
	return 0
static func can_talk(n: Node) -> bool:
	return false
static func anim_player(n: Node) -> AnimationPlayer:
	return null
static func describe(target: Node3D) -> String:
	return ""
static func display_name(n: Node) -> String:
	return ""
static func hit_points(n: Node) -> int:
	return 0
static func max_hit_points(n: Node) -> int:
	return 0
static func set_hit_points(n: Node, hp: int) -> void:
	pass
static func set_max_hit_points(n: Node, most: int) -> void:
	pass
static func is_dead(n: Node) -> bool:
	return false
static func is_down(n: Node) -> bool:
	return false
static func set_down(n: Node, down: bool) -> void:
	pass
static func is_engaged(n: Node) -> bool:
	return false
static func fight_target(n: Node) -> Node3D:
	return null
static func engage(n: Node, target: Node3D) -> void:
	pass
static func is_held(n: Node) -> bool:
	return false
static func hold_for(n: Node3D, seconds: float) -> void:
	pass
const KNOCKED_DOWN := "g1y1"     # the original's knockdown: the fall,
const LYING_THERE := "g1x1"      # lying there,
const STAND_UP := "g1z1"         # and getting back up
const KNOCKED := &"knocked_down"
static func knock_down(who: Node3D, seconds: float) -> void:
	pass
static func stand_from_dead(who: Node3D, then_clip: String) -> void:
	pass
static func is_knocked_down(who: Node) -> bool:
	return false
static func leave_fight(n: Node) -> void:
	pass
static func begin(attacker: Node3D, target: Variant) -> Dictionary:
	return {}
const SWING_FEAT := &"swing_feat"          # the combat feat this swing is (KotorCombatClips), for resolve
const SWING_ANSWER := &"swing_answer"      # how the one it's aimed at answers it: {"hit", "miss"} clips
const NEXT_HIT := &"next_hit"              # seconds from the swing's first blow to its next, in a clip with several
const FOLLOW_UP_AFTER := 0.45
static func finish(attacker: Node3D) -> void:
	pass
static func log_line(simple: String, dice: String, kind: String) -> void:
	pass
const COMBAT_FEATS := {
	28: {"family": "power", "ranged": false, "hit": -3, "damage": 3, "crit_bonus": 1},
	17: {"family": "power", "ranged": false, "hit": -3, "damage": 7, "crit_bonus": 1},
	83: {"family": "power", "ranged": false, "hit": -3, "damage": 12, "crit_bonus": 1},
	29: {"family": "blast", "ranged": true, "hit": -3, "damage": 3, "crit_bonus": 1},
	18: {"family": "blast", "ranged": true, "hit": -3, "damage": 7, "crit_bonus": 1},
	82: {"family": "blast", "ranged": true, "hit": -3, "damage": 12, "crit_bonus": 1},
	11: {"family": "flurry", "ranged": false, "hit": -4, "defense": 2, "extra": 1},
	91: {"family": "flurry", "ranged": false, "hit": -2, "defense": 1, "extra": 1},
	53: {"family": "flurry", "ranged": false, "hit": 0, "defense": 0, "extra": 1},
	30: {"family": "rapid", "ranged": true, "hit": -4, "defense": 4, "extra": 1},
	92: {"family": "rapid", "ranged": true, "hit": -2, "defense": 2, "extra": 1},
	26: {"family": "rapid", "ranged": true, "hit": 0, "defense": 0, "extra": 1},
	8: {"family": "critical", "ranged": false, "threat": 2, "defense": 5, "stun": "str"},
	19: {"family": "critical", "ranged": false, "threat": 3, "defense": 5, "stun": "str"},
	81: {"family": "critical", "ranged": false, "threat": 4, "defense": 5, "stun": "str"},
	31: {"family": "sniper", "ranged": true, "threat": 2, "defense": 5, "stun": "int"},
	20: {"family": "sniper", "ranged": true, "threat": 3, "defense": 5, "stun": "int"},
	77: {"family": "sniper", "ranged": true, "threat": 4, "defense": 5, "stun": "int"},
}
static func feat_numbers(id: int) -> String:
	return ""
const FEAT_CHANCE := 0.5                 # each attack, how often a creature with combat feats uses one
const FEAT_DEFENSE_SECONDS := 3.0        # a feat's Defense penalty lasts the round and this long after
const STUN_SECONDS := 6.0
const ATTACK_RESULT := {"hit": 1, "critical": 2, "miss": 4, "deflected": 5}    # GetLastAttackResult's numbers
static func combat_feats_of(n: Node) -> Dictionary:
	return {}
static func pick_combat_feat(attacker: Node3D) -> int:
	return 0
static func feat_defense_penalty(n: Node) -> int:
	return 0
static func critical_of(attacker: Node3D) -> Array:
	return []
static func resolve(attacker: Node3D, target: Variant) -> void:
	pass
static func effect_total(n: Node, kind: String, extra := -1) -> int:
	return 0
static func resisted(victim: Node, damage_type: int) -> int:
	return 0
static func immune_percent(victim: Node, damage_type: int) -> int:
	return 0
static func blow_type(attacker: Node3D) -> int:
	return 0
static func save_bonus(n: Node3D, which: int) -> int:
	return 0
static func body_center(n: Node3D) -> Vector3:
	return Vector3.ZERO
static func wields_saber(n: Node) -> bool:
	return false
static func hurt(attacker: Node3D, victim: Node3D, damage: int, damage_type := 0) -> void:
	pass
const STAGGER := &"stagger_clip"
const HEAVY := &"heavy_blow"         # a critical or a heavy blow: the original's full stagger even with modern animation
static func melee_reach(attacker: Node, target: Node) -> float:
	return 0.0
static func lie_dead(victim: Node3D) -> void:
	pass
