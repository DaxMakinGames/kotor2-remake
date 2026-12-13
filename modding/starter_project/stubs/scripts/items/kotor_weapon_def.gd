# A stub of the game's scripts/items/kotor_weapon_def.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorWeaponDef
extends KotorItemDef
## how it's held (baseitems.2da weaponwield), with what holds each that way
enum Wield { NONE = 0, STUN_BATON = 1, ONE_HANDED_MELEE = 2, TWO_HANDED_MELEE = 3, PISTOL = 4, RIFLE = 5, HEAVY_REPEATER = 6 }
var model
var wield: Wield
var bonus_dice: Array
var properties: Array[int]
func to_data() -> Dictionary:
	return {}
## the fields the game's weapon table has (Kotor.weapon_data)
func weapon_data() -> Dictionary:
	return {}
## one from the game's own data: its item rules and its weapon table entry
static func from_game(id: String, item: Dictionary, weapon: Dictionary) -> KotorWeaponDef:
	return null
