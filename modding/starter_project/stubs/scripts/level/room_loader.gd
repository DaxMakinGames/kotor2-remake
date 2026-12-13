# A stub of the game's scripts/level/room_loader.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
extends Node3D
class_name RoomLoader
signal level_loaded(module: String)
const FORCE_FIELD_SHADER = null
const WALL_LAYER := 8           # room geometry that stops the camera and sight lines
const WALL_MIN_SIZE := 0.6
const UV_FIXES := "res://data/uv_fixes.tres"     # KotorUVFixes, edited in the Inspector
const USE_LIGHTMAPS := true
const SUN_RANGE := 1000.0         # a light reaching this far is the area's sun (_make_sun)
const LIGHTMAP_SCALE := 1.1      # chosen by eye: the bakes alone look dimmer than the game, and 2.0 starts to wash out
const PROPS := "res://import/kotor/props/"
const CREATURES := "res://import/kotor/creatures/"
const BALLOON := "res://art/ui/balloon.tscn"
const BATCH_ROOMS := 4
const BATCH_PROPS := 8
const BATCH_CREATURES := 3
const MARKER_COLORS := {
	"waypoints": Color(0.3, 1.0, 0.4),
	"triggers": Color(0.8, 0.3, 1.0),
}
const HIDE_UNTEXTURED := true    # KOTOR doesn't draw meshes without a texture; false = compare
const NAV_AGENT_RADIUS := 0.4
const DOORWAY_WIDTH := 2.4
const DOORWAY_DEPTH := 3.0
const LYING_BODY := "p_kreiastunt"
const CHARACTER_ART := ["plc_gencorpse", "per_kolto2"]
const LYING_POSE := "CUT001L"
const LIGHT_SHADOWS := false          # shadows are expensive; turn on once things look right
const LIGHT_ENERGY_SCALE := 1.0
const LIGHT_RANGE_SCALE := 1.0
const LIGHT_ATTENUATION := 1.0
const AMBIENT_ENERGY := 1.0
const LIGHT_FADE_BEGIN := 30.0        # lights fade out beyond this distance from the camera
const LIGHT_FADE_LENGTH := 10.0
const LEVEL_END := "res://scenes/ui/level_end.tscn"
const FLOOR_SEARCH_METRES := 60
const EFFECT_ONLY_PROPS := ["plc_stmvntgrn"]     # nothing but an emitter in the game's model
const LOAD_MODELS := 0.55
const LOAD_ROOMS := 0.7
const LOAD_OBJECTS := 0.8
const LOAD_CREATURES := 0.9
const LOAD_NAVIGATION := 0.95
var module_name
var player_scene: PackedScene
var start_waypoint_tag
var show_markers
var use_current_module
var run_area_enter
var dev_level
var BASE
var loaded
const EARLY_REACH := 25.0                             # metres from a way out to another level
const FACES_CACHE := "user://cache/faces/%s.bin"
func load_module(new_module: String, entry_tag := "") -> void:
	pass
func refresh_enhanced_lighting() -> void:
	pass
const NAV_CACHE := "user://cache/nav/%s.res"
func load_room(room: String, pos: Vector3) -> void:
	pass
const COVER_MIN_HEIGHT := 0.5      # a prop this tall to this tall can be crouched behind and shot over
const COVER_MAX_HEIGHT := 1.5
const COVER_MIN_WIDTH := 0.35
func spawn_template_creature(resref: String, waypoint_tag: String) -> Node3D:
	return null
func spawn_creature_at(resref: String, pos: Vector3, yaw: float) -> Node3D:
	return null
func spawn_instance_at(inst: Dictionary, pos: Vector3, yaw: float) -> Node3D:
	return null
func spawn_created_again(resref: String, pos: Vector3, yaw: float) -> Node3D:
	return null
static func companion_template(resref: String) -> Variant:
	return null
func place_party_member(inst: Dictionary) -> Node3D:
	return null
const LOOSE_LIGHTMAP_ROOMS := ["101pert"]
const COPLANAR_LIFT := 0.0025          # how far a panel lying on another surface is moved out of it
const COPLANAR_SHARE := 0.6            # ...when at least this much of the panel is on that surface
func uv_rule(model: String, mesh: String, tex_name: String) -> Dictionary:
	return {}
var room_boxes: Dictionary[String, AABB]
const EXPLORE_EVERY := 0.4
func start_early(module: String) -> void:
	pass
