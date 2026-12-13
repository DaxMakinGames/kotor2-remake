# A stub of the game's scripts/kotor/kotor_save_upgrades.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorSaveUpgrades
extends RefCounted
const STEPS := {}                    # from version -> the static function taking a save to the next
static func upgrade(state: Dictionary, steps: Dictionary = STEPS, to_version: int = KotorSave.VERSION) -> Dictionary:
	return {}
static func version_of(state: Dictionary) -> int:
	return 0
static func too_new(state: Dictionary, current: int = KotorSave.VERSION) -> bool:
	return false
static func upgrade_mod(data: Dictionary, from_version: int, to_version: int, steps: Dictionary) -> void:
	pass
