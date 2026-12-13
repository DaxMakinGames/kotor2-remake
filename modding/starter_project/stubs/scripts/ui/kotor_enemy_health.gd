# A stub of the game's scripts/ui/kotor_enemy_health.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorEnemyHealth
extends CanvasLayer
const SCENE := "res://scenes/ui/enemy_health.tscn"
const MAX_DISTANCE := 25.0
const ABOVE_HEAD := 0.25
const FALLBACK_HEIGHT := 1.8
const LAG_SPEED := 0.6          # the pale part of the bar drains at this share of the whole, per second
const DIM := 0.6
const RING_SIZE := 1.7              # metres across the ring's box: the ring itself is a little inside it
const RING_DEPTH := 0.3             # how far up and down from the floor it reaches (a step, a slope)
const RING_LOCK_SECONDS := 0.25
const RING_OPEN := 1.35             # a new target's ring starts this much wider and closes in
const RING_GLOW := 1.6
const WIND_UP_HEIGHT := 3.0
const WIND_UP := Color(1.0, 0.78, 0.35, 0.85)        # the blow coming: amber, white in its last moment
const WIND_UP_NEAR := 0.8
static func wind_up_of(who: Node3D) -> float:
	return 0.0
