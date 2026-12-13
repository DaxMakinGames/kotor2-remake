# A stub of the game's scripts/kotor/kotor_guard.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorGuard
extends Node
const IFRAMES := 0.35
const DODGE_TIME := 0.32
const DODGE_SPEED := 9.0
const COOLDOWN := 0.9
const TAP := 0.22                 # a Sprint press this short is a dodge
const BLOCK_SHARE := 0.4
const BLOCK_SPEED := 0.45
const PARRY_WINDOW := 0.3
const GLANCE_MARGIN := 4
const GLANCE_SHARE := 0.35
const DODGE_UNTIL := &"dodge_until"
const DODGE_READY := &"dodge_ready"
const BLOCK_SINCE := &"block_since"
const PARRY_USED := &"parry_used"
const RIPOSTE := &"riposte_vs"
const DASH := &"dash"             # [direction, until]: PlayerMovement moves the body this way meanwhile
var dodges
var parries
static func modern() -> bool:
	return false
func dodge(who: Node3D, dir: Vector3) -> bool:
	return false
func set_blocking(who: Node3D, on: bool) -> void:
	pass
static func blocking(who: Node) -> bool:
	return false
static func answer(attacker: Node3D, victim: Node3D, hits: bool) -> String:
	return ""
static func blocked_damage(victim: Node, damage: int) -> int:
	return 0
static func parried(attacker: Node3D, victim: Node3D) -> void:
	pass
static func riposte(attacker: Node3D, victim: Node3D) -> bool:
	return false
static func glances(victim: Node3D, short: int) -> bool:
	return false
static func glance_share(attacker: Node3D) -> float:
	return 0.0
