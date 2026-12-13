# A stub of the game's scripts/ui/kotor_pazaak_ui.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorPazaakUI
extends CanvasLayer
const SCENE := "res://scenes/ui/pazaak.tscn"     # its frame, to arrange in the editor
signal finished(won: bool)
const LAYER := 42
const CARD_SIZE := Vector2(64, 86)
const MAIN_COLOR := Color(0.42, 0.7, 0.5)
const PLUS_COLOR := KotorUiKit.ACCENT
const MINUS_COLOR := KotorUiKit.WARN
const EITHER_COLOR := KotorUiKit.GOLD
const SPECIAL_COLOR := KotorUiKit.FORCE
static var pace
var opponent_deck
var end_script
var max_wager
var tutorial
var opponent: Node
var game
var wager
var side_deck: Array
var phase
static func open(host: Node, deck_row: int, script_name: String, most: int, show_tutorial: bool, against: Node) -> KotorPazaakUI:
	return null
func opponent_name() -> String:
	return ""
static func card_color(code: String, main: bool) -> Color:
	return Color()
func play_card(i: int, value: int) -> void:
	pass
