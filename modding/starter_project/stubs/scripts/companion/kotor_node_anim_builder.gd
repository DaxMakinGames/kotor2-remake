# A stub of the game's scripts/companion/kotor_node_anim_builder.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorNodeAnimBuilder
extends RefCounted
const FILE := "res://import/kotor/creatures/node_anims.json"
const ROLES := {
	"pause1": ["pause1", "cpause1", "pause2", "cpause2"],
	"walk": ["walk", "cwalk"],
	"run": ["run", "crun", "walk", "cwalk"],
	"walkback": ["walkback", "cwalkback", "walk", "cwalk"],
}
const LOOPED := ["pause1", "pause2", "pause3", "cpause1", "cpause2", "walk", "cwalk",
		"run", "crun", "walkback", "cwalkback"]
const RESTORE_REST := true      # put every node on its exact rest transform from the game data
const POS_TOLERANCE := 0.02
const ROT_TOLERANCE := 0.03
static func reset_cache() -> void:
	pass
static func add_animations(root: Node3D, model_name: String) -> AnimationPlayer:
	return null
