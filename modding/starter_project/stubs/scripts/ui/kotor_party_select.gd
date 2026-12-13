# A stub of the game's scripts/ui/kotor_party_select.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorPartySelect
extends CanvasLayer
const SCENE := "res://scenes/ui/party_select.tscn"     # its layout, to arrange in the editor
signal finished(accepted: bool)
const LAYER := 40
const CARD_SIZE := Vector2(200, 248)
var exit_script
var forced: Array
var can_cancel
static func open(host: Node, exit_script_name := "", forced_npcs: Array = [], allow_cancel := true) -> KotorPartySelect:
	return null
static func candidates() -> Array:
	return []
