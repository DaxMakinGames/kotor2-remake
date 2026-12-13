# A stub of the game's scripts/ui/kotor_menu_tabs.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorMenuTabs
extends HBoxContainer
signal picked(page: String)
const TITLES := {"Powers": "Abilities"}
const ICONS := {"Inventory": "inventory", "Character": "character", "Powers": "powers", "Party": "party", "Journal": "journal",
		"Map": "map", "Records": "records"}
const ICON_DIR := "res://art/ui/tabs/"
const ICON_SIZE := Vector2(54, 48)
const ORDER := ["Inventory", "Character", "Powers", "Party", "Journal", "Map"]      # as the original's row
static func title_of(page: String) -> String:
	return ""
const CREDITS_MARGIN := 40.0
func show_current(page: String) -> void:
	pass
