# A stub of the game's scripts/mods/kotor_item_def.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorItemDef
extends Resource
var resref
var replaces_game_item
var display_name
var text
var base
var tag
var cost
var charges
var upgrade_level
var props: Array[Dictionary]
var dice: Array
var worn: Dictionary
## the fields from the game's item rules (rules.json "items"), for a def made from the game's own data
func fill_item(id: String, item: Dictionary) -> void:
	pass
## numbers read from JSON as whole numbers (it gives 8.0 for 8): [[1, 8]], not [[1.0, 8.0]]
static func whole_numbers(v: Variant) -> Variant:
	return null
## the item rules' fields, as rules.json keeps them (props as [name, subtype, value])
func item_rules() -> Dictionary:
	return {}
## the dictionary KotorMod.add_item takes
func to_data() -> Dictionary:
	return {}
