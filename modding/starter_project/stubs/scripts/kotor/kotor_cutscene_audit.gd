# A stub of the game's scripts/kotor/kotor_cutscene_audit.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCutsceneAudit
static var on
static var notes: Array
static var conversation
static var current_script
static var in_scene
static var ordered: Dictionary[int, bool]
static func note(kind: String, what: String) -> void:
	pass
static func ordered_to_act(who: Object) -> void:
	pass
static func was_ordered(who: Object) -> bool:
	return false
static func take() -> Array:
	return []
