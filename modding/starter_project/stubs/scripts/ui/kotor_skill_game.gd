# A stub of the game's scripts/ui/kotor_skill_game.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorSkillGame
extends CanvasLayer
signal finished(won: bool)
const LAYER := 47
const BAR := Vector2(520, 26)
var title
var kind
var margin
var hits
var misses
static func play(host: Node, game_kind: String, heading: String, skill_margin: int, needed := 3) -> KotorSkillGame:
	return null
static func zone_width(m: int) -> float:
	return 0.0
static func sweep_speed(m: int) -> float:
	return 0.0
static func wanted(game_kind: String, dc: int) -> bool:
	return false
const REPLY_KINDS := {"computer": [0, "g_i_progspike01", "Slice the terminal", "spike"], "repair": [5, "g_i_parts01", "Make the repair", "part"]}
static func for_reply(text: String) -> Dictionary:
	return {}
static func best_skill(skill: int) -> int:
	return 0
static func play_reply(host: Node, game: Dictionary) -> bool:
	return false
