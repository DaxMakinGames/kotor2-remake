# A stub of the game's scripts/kotor/kotor_levels.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorLevels
const SCENE := "res://scenes/Peragus.tscn"     # the one scene every level loads in (a RoomLoader given a module name)
const DATA := "res://data/levels.json"
const DEFS := "res://data/levels/"
const IMPORTED := "res://import/kotor/"
static func data() -> Dictionary:
	return {}
static func start() -> String:
	return ""
static func place_name(module: String) -> String:
	return ""
static func folder(module: String) -> String:
	return ""
static func has_level(module: String) -> bool:
	return false
static func from_mod(module: String) -> bool:
	return false
static func name_of(module: String) -> String:
	return ""
static func short_name(module: String) -> String:
	return ""
const PLANETS := {
	"peragus": ["per", "har"], "ebon_hawk": ["ebo"], "telos": ["tel"], "nar_shaddaa": ["nar"], "dxun": ["dxn"],
	"onderon": ["ond"], "dantooine": ["dan"], "korriban": ["kor"], "ravager": ["nih"], "malachor": ["mal", "cor"],
}
static func planet_of(module: String) -> String:
	return ""
static func on_planet(planet: String) -> Array:
	return []
static func all() -> Array:
	return []
static func def(module: String) -> KotorLevelDef:
	return null
static func has_def(module: String) -> bool:
	return false
static func forget_defs() -> void:
	pass
static func number(table: String, key: String, default: float) -> float:
	return 0.0
static func ends_here(module: String) -> bool:
	return false
