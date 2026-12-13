# A stub of the game's scripts/kotor/kotor_engine_world.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorEngineWorld
extends KotorScriptEngine
const STANDARD_FACTION_FRIENDLY_1 := 2
class ItemRef extends RefCounted:
	var resref
	var holder: Variant
const GENDER_MALE := 0
const GENDER_FEMALE := 1
const OBJECT_TYPE_CREATURE := 1
const INVENTORY_SLOT_RIGHTWEAPON := 4
const ANIMATION_READY := 19         # means whichever ready stance fits what they hold
const SKILL_STEALTH := 2
const DISTORTION := "VFX_DUR_DISTORTION"
const CLOAK_REMOVAL := "VFX_DUR_CLOAK_REMOVAL"
const JUST_CREATED_MS := 2000          # a creature this new, given CLOAK_REMOVAL, comes out of thin air
const STEALTHED := &"stealthed"
const MAX_STAGED_DELAY := 5.0      # a longer DelayCommand isn't waiting on anything in the shot
var game: Node
var conversation_begun
var trace_effects: Variant
var staging
class Eff extends RefCounted:
	var spell
	var kind
	var amount
	var extra
	var source: Variant
	var type_number
	var linked
const DURATION_INSTANT := 0
const DURATION_TEMPORARY := 1
const EFFECT_TYPES := {"resurrect": 14, "beam": 21, "paralyze": 27, "cutscene_paralyze": 27, "stun": 29, "cutscene_stunned": 29, "droid_stun": 29, "sleep": 30, "poison": 31,
		"attack_increase": 40, "damage_increase": 42, "movement_speed_increase": 48, "movement_speed_decrease": 49, "disguise": 62, "blind": 67, "visual": 75}
const HOLDING_EFFECTS := ["horrified", "paralyze", "sleep", "stun", "cutscene_paralyze", "cutscene_horrified", "cutscene_stunned", "droid_stun", "choke", "knocked_down"]
const RACIAL_DROID := 5
const RACIAL_HUMAN := 6
const OBJECT_DOOR := 8
const OBJECT_WAYPOINT := 32
const OBJECT_PLACEABLE := 64
const ACTION_QUEUE_EMPTY := 65534
const OBJECT_SOUND := 512
const CREATED_PROPS := {"stmventi": "plc_stmventi", "stmventc": "plc_stmventc", "blastsmoke": "plc_smoke", "gasvent": "plc_stmvntgrn",
		"gas": "plc_poisongas"}       # gas1-gas4: the poison Visquis floods his chamber with (a_visquis_ambush, 305NAR)
const CREATURE_TYPE_PLAYER_CHAR := 1
const CREATURE_TYPE_REPUTATION := 3
const REPUTATION_FRIEND := 0
const REPUTATION_ENEMY := 1
const ALIGNMENT_LIGHT := 2
const ALIGNMENT_DARK := 3
const EFFECT_IMMUNITIES := {"poison": 2, "horrified": 4, "paralyze": 6, "movement_speed_decrease": 24, "stun": 12, "sleep": 13, "mind_trick": 16,
		"droid_stun": 33, "knocked_down": 28, "choke": 6}
const IMMUNITY_DECREASES := {"ability": 19, "attack_increase": 20, "damage_increase": 21, "ac": 23, "saves": 25, "skill": 27}
const POISON_EVERY := 3.0
const KNOCKDOWN_SECONDS := 2.5
const PUSH_DISTANCE := 1.6
const RANGED_WIELDS := [4, 5]
const TALKVOLUME_SHOUT := 2
const TALKVOLUME_SILENT_SHOUT := 4
const SHOUT_METRES := 30.0
const PARTY_STYLES := {"follow": 0, "defend": 1, "hold": 1, "passive": 2}      # PARTY_AISTYLE_AGGRESSIVE, DEFENSIVE, PASSIVE
const FEEDBACK_TEXT := ["Resisted", "Immune", "Saved"]      # feedbacktext.2da
class Talent extends RefCounted:
	var kind
	var id
	var free
	func _init(talent_kind: int, talent_id: int) -> void:
		pass
const TALENT_SPELL := 0
const TALENT_FEAT := 1
const TALENT_SKILL := 2
const SHIELD_LOOK := 1          # a temp_hp effect's extra: it's a shield (forceshields.2da has its own look), so it shows
const FORCE_SHIELD_ABSORBS := [50, 70, 100, 60, 80, 110, 40, 50, 80, 100, 50, 70]
const ALIGNMENT_NEUTRAL := 1
func _init(kotor: Node) -> void:
	pass
func set_level_scripts(dir: String) -> void:
	pass
func has_script(script_name: String) -> bool:
	return false
func stage_busy() -> bool:
	return false
func stage_moving() -> bool:
	return false
func staged_queues() -> Array:
	return []
func stage_done() -> void:
	pass
class Loc extends RefCounted:
	var position
	var rotation_y
static func to_godot(v: Vector3) -> Vector3:
	return Vector3.ZERO
static func to_kotor(p: Vector3) -> Vector3:
	return Vector3.ZERO
static func facing_to_rotation(degrees: float) -> float:
	return 0.0
static func rotation_to_facing(radians: float) -> float:
	return 0.0
const DESTROY_FADE := 0.6
const CREATE_FADE := 0.4
var entering_override: Variant
