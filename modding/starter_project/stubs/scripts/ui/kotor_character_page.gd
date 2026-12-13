# A stub of the game's scripts/ui/kotor_character_page.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCharacterPage
extends KotorMenuPage
const LEVEL_UP_SCENE := "res://scenes/ui/menu/level_up.tscn"
const LISTS := ["Skills", "Feats", "Force powers"]
const POWER_FILTERS := ["All", "Light", "Universal", "Dark", "Can afford"]
const SIDES := {"G": "Light", "-": "Universal", "E": "Dark"}
const ATTRIBUTE_TOP := 30.0            # where an attribute's bar is full
const FACE_LAYER := 20                 # the render layer the face preview sees (as the inventory's figure)
const CHIP_FACE := 32
const GEAR_ICON := 30.0
const POWER_WIDTH := 240.0
const SKILL_WIDTH := 380.0            # a skill's row at most this wide: more columns on a wide screen, the number near its name
const HUD = null
var key
var list_shown
var power_filter
func show_member(member_key: String) -> void:
	pass
const ROW := 29.0
const FIGURE := 1.9                   # metres of body the camera frames
class _AlignmentBar extends Control:
	var value
func open_inventory(slot: String) -> void:
	pass
static func alignment_words(value: int) -> String:
	return ""
