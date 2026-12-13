# A stub of the game's scripts/kotor/kotor_room_reverb.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorRoomReverb
const LAYER := 1 << 19                 # physics layer 20: only sound players look for these zones
const KINDS := {
	&"Reverb small": [0.22, 0.55, 8.0, 0.15],
	&"Reverb medium": [0.5, 0.45, 18.0, 0.2],
	&"Reverb large": [0.82, 0.35, 45.0, 0.28],
}
const ECHO_BUS := &"Echo"              # all three go through it: the pause menu's "Room echo" slider (Kotor.settings)
const SMALL_VOLUME := 350.0            # cubic metres: below this a room is small
const LARGE_SPAN := 24.0               # metres across, or
const LARGE_VOLUME := 5000.0           # cubic metres: above either, a hall
static func make_buses() -> void:
	pass
static func kind_for(box: AABB) -> StringName:
	return &""
static func add_to_room(room: Node3D, box: AABB) -> Area3D:
	return null
static func echo_at(world: World3D, pos: Vector3) -> Array:
	return []
