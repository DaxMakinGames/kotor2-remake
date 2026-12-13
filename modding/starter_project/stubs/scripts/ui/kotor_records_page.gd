# A stub of the game's scripts/ui/kotor_records_page.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorRecordsPage
extends VBoxContainer
const SECTIONS := ["Achievements", "Bestiary", "Fight stats", "Factions", "Lessons", "Simulator"]
const BADGE := 34
func draws_own_cards() -> bool:
	return false
func _init() -> void:
	pass
func page_opened() -> void:
	pass
