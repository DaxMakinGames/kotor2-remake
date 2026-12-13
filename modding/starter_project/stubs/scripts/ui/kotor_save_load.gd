# A stub of the game's scripts/ui/kotor_save_load.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorSaveLoad
extends CanvasLayer
signal finished
const SCENE := "res://scenes/ui/menu/save_load.tscn"
const LEVEL := KotorLevels.SCENE
var saving
static func open(host: Node, for_saving: bool) -> KotorSaveLoad:
	return null
