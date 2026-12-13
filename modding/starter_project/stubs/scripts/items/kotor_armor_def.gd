# A stub of the game's scripts/items/kotor_armor_def.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorArmorDef
extends KotorItemDef
var texture_files: Dictionary
func to_data() -> Dictionary:
	return {}
## the fields the game's armour table has (Kotor.armor_of)
func armor_data() -> Dictionary:
	return {}
## one from the game's own data: its item rules and its armour table entry
static func from_game(id: String, item: Dictionary, armor: Dictionary) -> KotorArmorDef:
	return null
