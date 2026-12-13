# A stub of the game's scripts/ui/kotor_ui_kit.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorUiKit
const CARD := Color(0.025, 0.045, 0.07, 0.86)     # the original's look in our colours: navy boxes with thin accent edges
const CARD_EDGE := Color(0.47, 0.72, 1.0, 0.3)
const TILE := Color(0.025, 0.045, 0.07, 0.8)
const TILE_HOVER := Color(0.47, 0.72, 1.0, 0.12)
const DIM := Color(1, 1, 1, 0.5)
const GOOD := Color(0.55, 0.85, 0.62)
const GOLD := Color(1.0, 0.85, 0.45)
const ACCENT := Color(0.47, 0.72, 1.0)       # Setup's ACCENT: the thing to press, what's selected, the shield
const WARN := Color(1.0, 0.62, 0.55)         # Setup's WARN_COLOR: low health, something wrong
const FORCE := Color(0.72, 0.62, 1.0)
const INK := Color(0.03, 0.05, 0.08)         # text on an accent button
const BACK := [Color(0.025, 0.03, 0.04), Color(0.055, 0.065, 0.085), Color(0.1, 0.12, 0.155)]   # Setup's backdrop
const GLOW := Color(0.35, 0.55, 0.85, 0.22)
const SIDEBAR := Color(0, 0, 0, 0.28)
const HAIRLINE := Color(0.47, 0.72, 1.0, 0.18)
const THEME := "res://scenes/ui/kotor_ui.tres"
static func theme() -> Theme:
	return null
static func kit_theme() -> Theme:
	return null
static func refresh_kit_theme() -> void:
	pass
static func styled(c: Control, variation: StringName) -> Control:
	return null
static func figure_frame() -> StyleBoxFlat:
	return null
static func card_style() -> StyleBoxFlat:
	return null
static func card(title := "", min_width := 0.0) -> PanelContainer:
	return null
static func card_body(panel: PanelContainer) -> VBoxContainer:
	return null
static func heading(text: String) -> Label:
	return null
static func label(text: String, size := 15, color := Color.WHITE) -> Label:
	return null
static func tile(name: String, value: String, sub := "", value_size := 24, min_width := 0.0) -> Button:
	return null
static func stat(name: String, value: String, modifier := "", value_size := 28, min_height := 0.0) -> Button:
	return null
static func pill(text: String, color := Color(1, 1, 1, 0.75), size := 12) -> PanelContainer:
	return null
static func heading_row(text: String, value := "", value_color := Color(1, 1, 1, 0.75)) -> HBoxContainer:
	return null
static func grouped(n: int) -> String:
	return ""
static func icon_row(icon: Texture2D, name: String, value: String, value_color := Color.WHITE, icon_size := 24) -> Button:
	return null
static func row(name: String, value: String, value_color := Color.WHITE) -> Button:
	return null
static func badge(on: Control, shown: bool) -> void:
	pass
static func segmented() -> PanelContainer:
	return null
static func segmented_row(track: PanelContainer) -> HBoxContainer:
	return null
static func segment(text: String) -> Button:
	return null
static func pick_segment(b: Button, on: bool, count := -1) -> void:
	pass
static func action_pill(text: String, color := Color(1, 1, 1, 0.8)) -> Button:
	return null
static func tag(text: String, color := Color(1, 1, 1, 0.75)) -> Button:
	return null
static func bar(value: float, most: float, color := Color(1, 1, 1, 0.8), height := 6.0) -> ProgressBar:
	return null
static func grid(columns: int, gap := 8) -> GridContainer:
	return null
static func clear(box: Node) -> void:
	pass
static func wrap(node: Control, min_width := 0.0) -> PanelContainer:
	return null
static func template(owner: Node, node: Node) -> Node:
	return null
class TemplateKeeper extends Node:
	var kept: Array[Node]
static func backdrop(parent: Control) -> void:
	pass
static func sidebar_style() -> StyleBoxFlat:
	return null
static func primary(b: Button) -> void:
	pass
static func secondary(b: Button) -> void:
	pass
static func style_bar(p: ProgressBar, color: Color, track := Color(1, 1, 1, 0.1)) -> void:
	pass
static func eyebrow(text: String, size := 12) -> Label:
	return null
static func tab(b: Button) -> void:
	pass
static func title_block(title: Label, eyebrow_text: String, size := 34) -> void:
	pass
static func slider(sl: HSlider) -> void:
	pass
static func game_sidebar(parent: Control, width: float) -> void:
	pass
