# A stub of the game's scripts/vfx/kotor_contact_shadows.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorContactShadows
extends Node
const NODE_NAME := &"ContactShadow"
const GROUPS := [&"player", &"npc"]
const CHECK_EVERY := 0.5
const DARKNESS := 0.55                # at the middle, under their feet
const MIN_SIZE := 0.9
const MAX_SIZE := 3.2                  # a droid or a beast; a person comes out about 1.2
const REACH := 1.6                    # how far below their feet the floor can be and still take it; it fades over this
const LIFT := 0.025                   # above the floor, so it never flickers into it
const FLOOR_MASK := 2                 # the walkmeshes' layer (room_loader: collision_layer 3); people aren't on it
const FADE_FROM := 28.0               # metres from the camera where it starts to fade, for the cost of a crowded room
static func add_to(who: Node3D) -> MeshInstance3D:
	return null
