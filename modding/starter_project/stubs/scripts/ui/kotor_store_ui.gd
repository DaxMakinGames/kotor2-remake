# A stub of the game's scripts/ui/kotor_store_ui.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorStoreUI
extends CanvasLayer
const SCENE := "res://scenes/ui/store.tscn"     # its layout, to arrange in the editor
signal finished
const LAYER := 38
const BUY := 0
const SELL := 1
const BUYBACK := 2
var tag
var data
var bonus_up
var bonus_down
const FILTERS := ["All", "Weapons", "Armor", "Usable", "Gear", "Upgrades", "Junk"]
const SORTS := ["Name", "Price"]
var amount
static func open(host: Node, store_tag: String, store: Dictionary, markup := 0, markdown := 0) -> KotorStoreUI:
	return null
func worth(resref: String) -> int:
	return 0
func buy_price(resref: String) -> int:
	return 0
func sell_price(resref: String) -> int:
	return 0
func stock() -> Array:
	return []
func sellable() -> Array:
	return []
func junk_for_sale() -> Array:
	return []
func junk_value() -> int:
	return 0
static func in_filter(resref: String, filter: String) -> bool:
	return false
func filters_shown() -> Array:
	return []
func change_filter(by: int) -> void:
	pass
func member_key() -> String:
	return ""
func change_member(by: int) -> void:
	pass
func fit_for(resref: String) -> int:
	return 0
func most() -> int:
	return 0
func change_amount(by: int) -> void:
	pass
func buyback_items() -> Array:
	return []
func haggle() -> void:
	pass
func price_of(resref: String) -> int:
	return 0
func sell_junk() -> void:
	pass
func next_tab() -> void:
	pass
