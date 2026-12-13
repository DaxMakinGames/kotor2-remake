# A stub of the game's scripts/kotor/kotor_crafting.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCrafting
extends Node
const BENCH := "bench"
const LAB := "lab"
const MARK := "~"
const T = null
const SCENE := "res://scenes/ui/crafting_station.tscn"
const SLOTS_RANGED := [4, 6, 5]           # targeting, firing chamber, power pack
const SLOTS_MELEE := [7, 8, 9]            # grip, blade, energy cell
const SLOTS_SABER := [0, 1, 2, 3]         # crystal, lens, emitter, energy cell
const SLOTS_ARMOR := [11, 10]             # underlay, overlay
const SLOT_NAMES := ["Crystal", "Lens", "Emitter", "Energy Cell", "Targeting", "Power Pack", "Firing Chamber", "Grip", "Edge",
		"Energy Cell", "Overlay", "Underlay"]
const BREAKDOWN_SKILL := {BENCH: 5, LAB: 7}
const TUTORIALS := {"000_medstation": "000_MedStation", "000_workbench": "000_Workbench"}
func conversation_started(conv: String) -> void:
	pass
func data() -> Dictionary:
	return {}
func mira_here() -> bool:
	return false
func best_at(skill: int) -> Array:
	return []
static func skill_name(skill: int) -> String:
	return ""
func parts_item(station: String) -> String:
	return ""
func parts_owned(station: String) -> int:
	return 0
static func parts_word(station: String) -> String:
	return ""
func cost_to_make(resref: String) -> int:
	return 0
func groups(station: String) -> Array:
	return []
func recipes(station: String, group: int) -> Array:
	return []
func why_not_make(station: String, recipe: Dictionary) -> String:
	return ""
func make(station: String, recipe: Dictionary) -> bool:
	return false
func station_for(resref: String) -> String:
	return ""
func can_break(station: String, resref: String) -> bool:
	return false
func breakable(station: String) -> Array:
	return []
func breakdown_skill(station: String, resref: String) -> int:
	return 0
func parts_back(station: String, resref: String) -> int:
	return 0
func break_down(station: String, resref: String) -> int:
	return 0
func is_variant(resref: String) -> bool:
	return false
func base_of(resref: String) -> String:
	return ""
func unique_of(resref: String) -> String:
	return ""
func make_unique(id: String, base: String) -> String:
	return ""
func slots_of(resref: String) -> Dictionary:
	return {}
func slot_types(resref: String) -> Array:
	return []
func upgrade_level(resref: String) -> int:
	return 0
func upgrade_type(upgrade: String) -> int:
	return 0
func slot_level(slot_type: int) -> int:
	return 0
func slot_open(resref: String, slot_type: int) -> bool:
	return false
func upgradeable(resref: String) -> bool:
	return false
func fitting(resref: String, slot_type: int) -> Array:
	return []
func upgradeable_items() -> Array:
	return []
func fit(resref: String, slot_type: int, upgrade: String) -> String:
	return ""
func preview(resref: String, slot_type: int, upgrade: String) -> String:
	return ""
func forget_preview() -> void:
	pass
func wearer_of(resref: String, key: String) -> Array:
	return []
func variant_rules(resref: String) -> Dictionary:
	return {}
func variant_weapon(resref: String, base_weapon: Dictionary) -> Dictionary:
	return {}
func crystal_saber(resref: String) -> String:
	return ""
func crystal_colour(resref: String) -> String:
	return ""
func open_when_free(station: String) -> void:
	pass
