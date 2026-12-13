# A stub of the game's scripts/ui/kotor_mod_menu_page.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorModMenuPage
extends KotorMenuPage
const TABS_SCENE := "res://scenes/ui/menu/menu_tabs.tscn"
var tab
static func ensure(host: Node, page_id: String) -> KotorModMenuPage:
	return null
func close() -> void:
	pass
