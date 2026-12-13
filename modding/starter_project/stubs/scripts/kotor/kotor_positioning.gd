# A stub of the game's scripts/kotor/kotor_positioning.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorPositioning
extends RefCounted
const FLANK_ANGLE := 120.0
const FLANK_ATTACK := 2
const FLANK_DAMAGE := 2
const PINCER_REACH := 4.0          # the other fighter must be this close to the one they both fight
const COVER_DEFENSE := 4
const COVER_LOW := 0.75            # the height a low obstacle hides
const COVER_HIGH := 1.55           # a head still showing over it
const COVER_NEAR := 2.5            # the obstacle must be this close to the one it covers
const COVER_MIN_RANGE := 4.0
const COVER_LAYER := 1 << 20        # physics layer 21: props low enough to shoot over (room_loader._add_cover_box); only these rays look
const COVER_MASK := KotorEnemyAI.WALL_LAYER | COVER_LAYER
const COVER_GROUP := &"cover"       # those props' boxes, for a shooter looking for somewhere to crouch
const STEALTH_WINDOW := 3.0        # seconds after the field drops for an attack that a stealthy approach started
const BOSS_OVER := 3
static var force_next
const WEAPON_EDGE := {"saber": 4, "melee": 2, "unarmed": -2, "ranged": 0}
const STEALTH_SKILL := 2
const AWARENESS := 3
static func edge(attacker: Node3D, victim: Node3D) -> Dictionary:
	return {}
static func flanking(attacker: Node3D, victim: Node3D) -> bool:
	return false
static func in_cover(attacker: Node3D, victim: Node3D) -> bool:
	return false
static func takedown(attacker: Node3D, victim: Node3D) -> String:
	return ""
