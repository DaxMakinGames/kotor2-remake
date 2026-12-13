# A stub of the game's scripts/companion/companion_definition.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name CompanionDefinition
extends Resource
var resref
var display_name
var appearance_id
var outfit_letter
var body
var head
var body_tex
var body_tex_variants: PackedStringArray
var texture_variation
var walk_speed
var run_speed
var supermodel
var outfits: Dictionary
static func from_dict(d: Dictionary) -> CompanionDefinition:
	return null
func dressed_in(armor: String, own_variation: int) -> Array:
	return []
func to_entry() -> Dictionary:
	return {}
