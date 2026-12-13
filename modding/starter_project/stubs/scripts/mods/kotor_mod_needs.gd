# A stub of the game's scripts/mods/kotor_mod_needs.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorModNeeds
extends RefCounted
## mod id -> the lowest version it must be ("" for any), from a mod.json's "requires" in either form
static func of(info: Dictionary) -> Dictionary[String, String]:
	return {}
## the numbers of a version: "1.2.3-beta" -> [1, 2, 3]
static func numbers(version: String) -> Array[int]:
	return []
## -1, 0 or 1: a before, the same as, or after b. Missing numbers count as 0 ("1.2" = "1.2.0").
static func compare(a: String, b: String) -> int:
	return 0
## [have] is [want] or later; an empty [want] takes any version
static func at_least(have: String, want: String) -> bool:
	return false
