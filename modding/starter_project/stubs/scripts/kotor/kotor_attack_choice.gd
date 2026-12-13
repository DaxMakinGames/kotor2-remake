# A stub of the game's scripts/kotor/kotor_attack_choice.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorAttackChoice
const NORMAL := -1
static func options(who: Node) -> Array:
	return []
static func chosen(who: Node) -> int:
	return 0
static func cycle(who: Node, by := 1) -> void:
	pass
static func name_of(id: int) -> String:
	return ""
static func icon_of(id: int) -> Texture2D:
	return null
