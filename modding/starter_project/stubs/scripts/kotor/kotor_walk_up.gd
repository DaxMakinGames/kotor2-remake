# A stub of the game's scripts/kotor/kotor_walk_up.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorWalkUp
extends RefCounted
const START_RANGE := 4.0        # farther than this, a speaker comes to you before talking
const STOP_AT := 2.0            # and stops this close (the action queue keeps them out of your own space)
const RUN_FROM := 8.0           # farther than this, they run: nobody strolls across a room while you wait
const GIVE_UP_EXTRA := 3.0      # seconds beyond the trip's own time before they talk from where they are
const GIVE_UP_LEAST := 6.0
const GIVE_UP_MOST := 20.0
const CALL_OUT_FROM := 6.0      # while someone coming over is farther than this, lines don't wait for them
const MEET_REACH := 10.0        # a walk ending this near the listener is coming over to them
const COMES_NEARER := 3.0       # and has to close the gap by at least this much to count
static func approach(speaker: Node3D, listener: Node3D) -> Dictionary:
	return {}
static func calls_out(queues: Array, player: Node3D) -> bool:
	return false
