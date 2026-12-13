# A stub of the game's scripts/kotor/kotor_force_physics.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorForcePhysics
const THROW := 3.2                  # metres, at full strength
const FLIGHT := 0.42                # seconds in the air
const ARC := 0.6                    # metres of rise at the middle of the throw
const MARGIN := 0.45                # stopped this short of a wall
const CARRY_REACH := 0.9            # others this near the path go down too
const CARRY_SHARE := 0.35           # of the throw, for those carried along
const FALL_FROM := 1.6              # a drop past this hurts
const FALL_PER_DIE := 2.0           # 1d6 for every this many metres more
const FALL_MOST := 4                # dice at most
const LIMP_AFTER := 0.6             # still counts as "thrown" this long after landing, for a body going limp
const THROWN := &"force_thrown"     # on someone in the air (and just after): until when, in game seconds
const SCATTER_REACH := 2.5          # loose things this near a pushed target fly
const WAVE_REACH := 6.0             # and this near the caster of a wave
const LOOSE_MOST := 1.2             # metres across, at most, for a thing that can fly
const DEBRIS_LAYER := 1 << 22       # flung things: they hit the floor, walls and each other, never people
const DEBRIS_MASK := 2 | KotorEnemyAI.WALL_LAYER | DEBRIS_LAYER
const SETTLE := 5.0                 # seconds a flung thing tumbles before it's still for good
static var last_throw
static func enabled() -> bool:
	return false
static func shoving_power() -> bool:
	return false
static func is_thrown(n: Node) -> bool:
	return false
static func throw(target: Node3D, from: Node3D, share := 1.0, carry := true) -> void:
	pass
static func plan_throw(target: Node3D, away: Vector3, distance: float) -> Dictionary:
	return {}
static func in_the_way(target: Node3D, from: Node3D, start: Vector3, land: Vector3) -> Array[Node3D]:
	return []
static func after_death(victim: Node3D) -> bool:
	return false
static func scatter(center: Vector3, from: Vector3, reach: float) -> int:
	return 0
static func loose(prop: Node3D) -> bool:
	return false
static func fling(prop: Node3D, impulse: Vector3) -> bool:
	return false
