# A stub of the game's scripts/ui/kotor_menu_page.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorMenuPage
extends CanvasLayer
const PAGE_ORDER := ["Inventory", "Character", "Powers", "Party", "Journal", "Map"]      # the original's order
const KIT_DONE := &"kit_done"        # meta: modernize has seen this node
const PLAY_UI := &"play_ui"         # health bars, prompts: put away while a page covers the screen, as nothing updates them
const PAGE_KEYS := {"Character": &"menu_character", "Powers": &"menu_powers", "Party": &"menu_party", "Inventory": &"inventory", "Journal": &"menu_journal", "Map": &"menu_map"}
var page_name
func bottom_bar() -> HBoxContainer:
	return null
func bottom_button(text: String, pressed: Callable) -> Button:
	return null
func is_open() -> bool:
	return false
func showing() -> bool:
	return false
func open() -> void:
	pass
func close() -> void:
	pass
const SMALLEST := 0.85
static func modernize(root: Node) -> void:
	pass
static func modernize_templates(page: Node) -> void:
	pass
static func page_order() -> Array:
	return []
static func compare_label() -> RichTextLabel:
	return null
static func show_changes(label: RichTextLabel, key: String, slot: String, resref: String) -> void:
	pass
