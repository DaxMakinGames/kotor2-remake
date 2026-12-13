# A stub of the game's scripts/ui/kotor_slot_picker.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorSlotPicker
extends PanelContainer
signal closed
const TILE := 52.0
const GAP := 6.0
var kind
var action: StringName
var choices: Array
var at
static func open_over(host: Control, slot: Control, kind_name: String, slot_action: StringName) -> KotorSlotPicker:
	return null
func move(by: int) -> void:
	pass
func pick() -> void:
	pass
func close() -> void:
	pass
