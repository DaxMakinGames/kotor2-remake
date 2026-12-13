# A stub of the game's scripts/kotor/kotor_stores.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorStores
extends RefCounted
const RESTOCK_AREAS := 8
const BUYBACK_MAX := 12
const HAGGLE_DC := 18
const HAGGLE_PERCENT := 10
const NOT_TRIED := -1
const LOST := 0
const WON := 1
static func hook_into(mods: KotorMods) -> void:
	pass
static func of(tag: String) -> Dictionary:
	return {}
static func visit(tag: String, data: Dictionary) -> bool:
	return false
static func restocks(resref: String) -> bool:
	return false
static func buyback(tag: String) -> Array:
	return []
static func sold(tag: String, resref: String, price: int, n := 1) -> void:
	pass
static func buyback_price(tag: String, resref: String) -> int:
	return 0
static func buy_back(tag: String, resref: String) -> bool:
	return false
static func haggled(tag: String) -> int:
	return 0
static func haggle_dc(data: Dictionary) -> int:
	return 0
static func haggle(tag: String, data: Dictionary, roll := -1) -> int:
	return 0
static func discount(tag: String) -> int:
	return 0
static func buying(tag: String, price: int) -> int:
	return 0
static func selling(tag: String, price: int) -> int:
	return 0
