# A stub of the game's scripts/kotor/kotor_follower.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorFollower
extends Node
signal arrived
enum Mode { HOLD, FOLLOW, GOTO }
const HEADING_RATE := 2.0
const RUN_FROM := 5.5      # breaks into a run past this far behind
const WALK_FROM := 3.5     # and drops back to a walk only this close: a gap between them, or it flips back and forth
const CATCH_UP_SCALE := 1.3
const TELEPORT_ALWAYS := 30.0            # nearer than this, nobody pops into view
const FORMATION := [Vector2(1.3, 1.6), Vector2(-1.3, 2.0), Vector2(0.0, 3.2)]
var follow_distance
var catch_up_distance
var acceleration
var mode
var leader: Node3D
var slot
const STUCK_SECONDS := 3.0
const STUCK_HEADWAY := 0.25             # less nearer than this in STUCK_SECONDS, and they've stopped getting anywhere
static func ensure(node: Node3D) -> KotorFollower:
	return null
func follow(who: Node3D, party_slot: int) -> void:
	pass
func reset_body() -> void:
	pass
func hold() -> void:
	pass
func goto(pos: Vector3, run := false) -> void:
	pass
func teleport(pos: Vector3) -> void:
	pass
