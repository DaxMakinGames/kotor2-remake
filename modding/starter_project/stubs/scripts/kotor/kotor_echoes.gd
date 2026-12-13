# A stub of the game's scripts/kotor/kotor_echoes.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorEchoes
extends Node
const KINDS := ["struggle", "hiding", "voice"]
const SEEN_FROM := 16.0              # metres: the shimmer shows within this
const USE_RANGE := 2.6
const APART := 14.0                  # from each other, the way in and the area's caches
const BIG_AREA := 40.0               # metres across the walkable floor: two echoes past this
const RESOLVE_SECONDS := 120.0
const CACHE_INDEX := 100             # an echo's cache, among KotorCaches' own: 100 + the echo's index
const GHOST_COLOR := Color(0.45, 0.75, 1.0)
const VOICES := [
	"\"Not here. Not like this.\"",
	"\"Keep the light on. Someone will come.\"",
	"\"I was told to wait. I waited.\"",
	"\"Whatever they promised you, it was a lie.\"",
	"\"Run. Don't look back for me.\"",
	"\"We were so close.\"",
	"\"Remember what we were. Please.\"",
	"\"I heard it again tonight, under the floor.\"",
]
func can_see() -> bool:
	return false
func spots_for(module: String, start: Vector3, map: RID) -> Array[Vector3]:
	return []
func kind_of(module: String, index: int) -> String:
	return ""
func meditate(echo: Node3D) -> void:
	pass
func hide_spot(from: Vector3, module: String, index: int, map: RID) -> Vector3:
	return Vector3.ZERO
func ghost(at: Vector3, facing: Vector3) -> Node3D:
	return null
func clear() -> void:
	pass
func echoes() -> Array[Node3D]:
	return []
