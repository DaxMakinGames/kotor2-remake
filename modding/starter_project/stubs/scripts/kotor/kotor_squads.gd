# A stub of the game's scripts/kotor/kotor_squads.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorSquads
extends RefCounted
const ROLE := &"squad_role"
const SHOOTER := "shooter"
const FLANKER := "flanker"
const LEADER := "leader"
const FIGHTER := "fighter"
const SQUAD_RANGE := 15.0          # enemies fighting this close together are a squad
const LEADS := 3                   # the squad size that gets a leader
const TOO_CLOSE := 3.2             # a shooter backs off from anyone nearer than this...
const BACK_SHORT := 0.5            # ...to this short of its gun's range (KotorTuning.gun_range: where it shoots from)
const COVER_NEAR := 4.3            # where a shooter looks for cover, from its target: past KotorPositioning.COVER_MIN_RANGE,
const COVER_SHORT := 0.2           # and this short of its gun's range
const COVER_TRIES := 12
const PROPS_LOOKED_AT := 8
const FLOOR_MASK := 2              # the walkmeshes (room_loader: layer 3), as KotorContactShadows reads them
const MOVE_EVERY := 5.0            # seconds between a shooter's moves (backing off, cover)
const FLANK_EVERY := 4.0
const FLANK_REACH := 3.0           # a squadmate this close to the target is "on" them
const FALL_BACK_AT := 0.25
const FALL_BACK := 8.0
const PATCH_UP := 0.2              # of their most health
const RALLY_RANGE := 12.0
const RALLY_SECONDS := 12.0
const RALLY_PLUS := 1
const FOCUS := 3.0                 # clever: metres of "nearer" the leader's target is to the rest
const _MOVED := &"squad_moved_at"
const _FELL := &"squad_fell_back"  # 1 on the way back, 2 done
const _RALLIED := &"squad_rallied"
static func hook_into(mods: KotorMods) -> void:
	pass
static func level() -> int:
	return 0
static func squad_of(enemy: Node3D) -> Array[Node3D]:
	return []
static func leader_of(enemy: Node3D) -> Node3D:
	return null
static func role_of(enemy: Node3D) -> String:
	return ""
static func act(enemy: Node3D, target: Node3D) -> bool:
	return false
static func rally(leader: Node3D) -> int:
	return 0
static var why
static func cover_spot(enemy: Node3D, target: Node3D) -> Variant:
	return null
static func floor_at(space: PhysicsDirectSpaceState3D, p: Vector3) -> Vector3:
	return Vector3.ZERO
