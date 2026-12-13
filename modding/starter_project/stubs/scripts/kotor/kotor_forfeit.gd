# A stub of the game's scripts/kotor/kotor_forfeit.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorForfeit
const NO_FORCE_POWERS := 1
const NO_ITEMS := 2
const NO_WEAPONS := 4
const DXUN_SWORD_ONLY := 8
const NO_ARMOR := 16
const NO_RANGED := 32
const NO_LIGHTSABER := 64
const NO_ITEM_BUT_SHIELD := 128
const EVENT := 4001                     # the user-defined event a forfeit sends the area
const DXUN_SWORD := "g_w_vbroswrd002"   # the Mandalorian sword 403DXN's a_set_forfeit hands over
const SABER_BASES := [8, 9, 10]         # baseitems.2da: lightsaber, double-bladed, short
const RANGED_WIELDS := [4, 5]
static func active() -> bool:
	return false
static func set_conditions(flags: int) -> void:
	pass
const WARN_FOR := 4.0                   # seconds: doing it again within this goes ahead
const RULE_WORDS := {NO_FORCE_POWERS: "no Force powers", NO_ITEMS: "no items", NO_WEAPONS: "no weapons",
		DXUN_SWORD_ONLY: "the Mandalorian sword only", NO_ARMOR: "no armour", NO_RANGED: "no ranged weapons",
		NO_LIGHTSABER: "no lightsabers", NO_ITEM_BUT_SHIELD: "no items but shields"}
static func rules_text(flags: int) -> Array:
	return []
static func go_ahead(who: Node, rule: int, doing: String) -> bool:
	return false
static func force_rule() -> int:
	return 0
static func item_rule(is_shield: bool) -> int:
	return 0
static func equip_rule(slot_id: String, resref: String) -> int:
	return 0
static func broken(who: Node, rule: int) -> bool:
	return false
static func equip_by_hand(key: String, slot_id: String, resref: String) -> void:
	pass
