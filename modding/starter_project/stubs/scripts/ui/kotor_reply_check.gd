# A stub of the game's scripts/ui/kotor_reply_check.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorReplyCheck
extends RefCounted
const SKILLS := {"com": 0, "dem": 1, "ste": 2, "awa": 3, "per": 4, "rep": 5, "sec": 6, "tre": 7}
const ABILITIES := {"str": 0, "dex": 1, "con": 2, "int": 3, "wis": 4, "cha": 5}
const NAMES := {"com": "Computer Use", "dem": "Demolitions", "ste": "Stealth", "awa": "Awareness", "per": "Persuade",
		"rep": "Repair", "sec": "Security", "tre": "Treat Injury", "str": "Strength", "dex": "Dexterity",
		"con": "Constitution", "int": "Intelligence", "wis": "Wisdom", "cha": "Charisma"}
static func of_expression(expression: Variant) -> Dictionary:
	return {}
static func of_values(values: Array) -> Dictionary:
	return {}
static func judge(check: Dictionary, who: Variant = null) -> Dictionary:
	return {}
static func words(judged: Dictionary) -> String:
	return ""
