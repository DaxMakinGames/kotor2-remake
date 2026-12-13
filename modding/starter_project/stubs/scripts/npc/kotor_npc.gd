# A stub of the game's scripts/npc/kotor_npc.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorNPC
extends Node3D
const NPC_SCENE := "res://scenes/npc/npc.tscn"
const DROID_SCENE := "res://scenes/npc/droid.tscn"
const HUMANOID_SCENE := "res://scenes/npc/humanoid.tscn"
const SCENES := {
	"c_mk1_drd": "res://scenes/npc/mining_droid.tscn",
	"c_mk2_drd": "res://scenes/npc/mining_droid.tscn",
}
const T = null
var sight_range
var never_throws: PackedStringArray
var throws_grenades
var appearance_id
var instance_data
static func create(inst: Dictionary, module := "") -> KotorNPC:
	return null
const NPC_SKINS := "res://data/npc_skins.tres"     # KotorNPCSkins, edited in the Inspector
static func worn_skin(inst: Dictionary, appearance_id: int, skin: int, module := "") -> int:
	return 0
static func scene_for(inst: Dictionary) -> String:
	return ""
static func tuned(who: Node, setting: StringName) -> float:
	return 0.0
const TUNING_NAME := {&"idle_chatter": &"idle_sound_chance"}
static func keeps(who: Node) -> PackedStringArray:
	return PackedStringArray()
func spawned() -> void:
	pass
func engaged(_target: Node3D) -> void:
	pass
func died() -> void:
	pass
