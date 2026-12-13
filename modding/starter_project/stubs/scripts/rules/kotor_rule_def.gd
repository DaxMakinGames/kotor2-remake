# A stub of the game's scripts/rules/kotor_rule_def.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorRuleDef
extends Resource
const DIR := "res://data/rules"
var id
var replace_all
## the rules table this kind changes ("feats", "powers", "classes", "creatures")
func table() -> String:
	return ""
## a field whose name in the rules isn't its name here (class and range are GDScript words): here -> there
func renamed() -> Dictionary:
	return {}
## the fields to lay over the game's entry: each changed from its default, or all of them with replace_all
func changes() -> Dictionary:
	return {}
## A new class (KotorClassDef with "like") gets the class it's like's places in the other tables: the feats it can
## take or is given, the levels its powers open at, its class skills, and any number it didn't set. How many it filled.
static func fill_new_classes(rules: Dictionary) -> int:
	return 0
## [rules] with [defs] laid over, in order (a later one wins); how many entries changed
static func apply_all(rules: Dictionary, defs: Array) -> int:
	return 0
## every KotorRuleDef saved under [dir], in file order (folders first)
static func found_in(dir: String) -> Array[KotorRuleDef]:
	return []
