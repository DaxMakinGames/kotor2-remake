# A stub of the game's scripts/ui/kotor_character_creation.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCharacterCreation
extends Control
const LEVEL := KotorLevels.SCENE
const TITLE := "res://scenes/ui/title.tscn"
const CLASSES := [3, 4, 5]         # Guardian, Consular, Sentinel: the Exile is always one
const CLASS_TEXT := {3: "A warrior of the Force. The most vitality and attack skill, and the fewest Force powers.",
		4: "A Force master. The most Force and powers, the least able in a fight without them.",
		5: "A Jedi of many talents. Between the other two, with the most skills."}
const CLASS_SHORT := {3: "Warrior", 4: "Force master", 5: "Many talents"}
const CLASS_ICON := {3: "if_jump01", 4: "if_focsense", 5: "if_immun01"}
const CLASS_COLOR := {3: Color(0.45, 0.7, 1.0), 4: Color(0.5, 0.9, 0.58), 5: Color(1.0, 0.84, 0.42)}
const STARTING_ABILITIES := {3: [16, 14, 14, 10, 12, 10], 4: [10, 10, 14, 12, 16, 14], 5: [12, 16, 12, 12, 12, 12]}
const ABILITY_TEXT := ["Melee attacks and their damage.", "Defense, blaster attacks, Reflex saves and Stealth.",
		"Vitality and Fortitude saves.", "Skill points, and Computer Use, Demolitions, Repair and Security.",
		"Force points, Will saves, Awareness and Treat Injury.", "Persuade, and how others take to you."]
const ATTRIBUTE_POINTS := 30
const ATTRIBUTE_BASE := 8
const ATTRIBUTE_MAX := 18
const STEP_NAMES := ["Identity", "Attributes", "Training"]
const STEP_TITLES := ["Who were you?", "What are you capable of?", "What remains of your training?"]
const TURN_SPEED := 0.35
const DRAG_TURN := 0.012           # radians per pixel dragged
const SPIN_AGAIN := 4.0            # seconds after a drag before it turns by itself again
const FACE_HOLD := 2.5             # seconds the camera stays on a new face
const FACE_CLOSE := Vector3(0, 1.5, 1.65)   # where the camera comes in to for a new face
var step
var respec
var reached
var male
var class_id
var head_index
var abilities: Array
var skills: Array
var powers: Array
var feats: Array
static func classes() -> Array[int]:
	return []
static func class_color(id: int) -> Color:
	return Color()
static func class_text(id: int) -> String:
	return ""
static func class_short(id: int) -> String:
	return ""
static func class_icon(id: int) -> Texture2D:
	return null
static func starting_abilities(id: int) -> Array:
	return []
func points_left() -> int:
	return 0
func skill_points() -> int:
	return 0
func skill_points_left() -> int:
	return 0
func begin() -> void:
	pass
signal respec_done(rebuilt: bool)
const SCENE := "res://scenes/ui/character_creation.tscn"
const RESPEC_LAYER := 60
static func open_respec(host: Node) -> KotorCharacterCreation:
	return null
class StepBadge extends Control:
	var number
	var index
	var owner_page: KotorCharacterCreation
class Tick extends Control:
	var color
