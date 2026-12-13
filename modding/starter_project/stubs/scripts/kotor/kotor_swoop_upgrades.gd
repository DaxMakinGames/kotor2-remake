# A stub of the game's scripts/kotor/kotor_swoop_upgrades.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorSwoopUpgrades
extends RefCounted
const TRACKS := [
	{"name": "Engine", "levels": ["Stock", "Tuned", "Racing", "Prototype"], "costs": [0, 500, 1500, 3000], "per_level": 0.2, "says": "Gear speeds"},
	{"name": "Thrusters", "levels": ["Stock", "Boosted", "Twin-stage", "Afterburner"], "costs": [0, 400, 1200, 2500], "per_level": 0.5, "says": "Acceleration"},
]
const RACED := "raced"
static func level(slot: int) -> int:
	return 0
static func top(slot: int) -> int:
	return 0
static func next_cost(slot: int) -> int:
	return 0
static func bonus_percent(slot: int, at := -1) -> int:
	return 0
static func buy(slot: int) -> bool:
	return false
static func raced() -> bool:
	return false
