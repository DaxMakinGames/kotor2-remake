# A stub of the game's scripts/kotor/kotor_action_queue.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorActionQueue
extends Node
const MOVE_TIMEOUT := 20.0
const ARRIVE_DISTANCE := 0.5
const MAX_INSTANT_PER_FRAME := 32    # an action that queues itself again waits for the next frame
const ROUND_ENDS := &"round_ends"     # when a swing cut short by moving would have ended (seconds): the next waits
var engine: KotorGameEngine
var starting_talk
static func ensure(actor: Node, script_engine: KotorGameEngine) -> KotorActionQueue:
	return null
const UNCOMMANDABLE := &"uncommandable"      # SetCommandable(FALSE): no new orders, no clearing, until it's given back
func locked() -> bool:
	return false
func add(action: Dictionary) -> void:
	pass
func clear() -> void:
	pass
func actor() -> Node:
	return null
func current_action() -> Dictionary:
	return {}
func is_busy() -> bool:
	return false
func is_attacking() -> bool:
	return false
func round_state() -> Dictionary:
	return {}
func queued_kinds() -> Array:
	return []
const MOST_QUEUED := 3              # attacks lined up behind the one under way: four rounds in all, as the original's queue
func queue_next_attack(target: Node3D, feat := -1) -> bool:
	return false
func queued_feats() -> Array:
	return []
func current_feat() -> int:
	return 0
func drop_queued(index: int) -> bool:
	return false
func is_moving() -> bool:
	return false
const WANDER_REACH := 6.0                 # how far a random walk strays at a time
const WANDER_PAUSE := 3.0
func end_scripted_pose() -> void:
	pass
static func round_left(who: Node) -> float:
	return 0.0
func cancel_attack() -> bool:
	return false
const TALK_GAP := 1.3            # how near someone else's walk brings them to the player: the distance they talk at
const SLIDE_REACH := 1.2
const SLIDE_SECONDS := 0.3
const DISSOLVE_OUT := 0.15
const DISSOLVE_IN := 0.25
