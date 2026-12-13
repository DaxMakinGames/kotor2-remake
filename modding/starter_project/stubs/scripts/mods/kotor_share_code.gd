# A stub of the game's scripts/mods/kotor_share_code.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorShareCode
const PREFIX := "K2R1-"
## the game's settings a code carries: how it plays, not the screen, sound or keys of whoever made it
const SETTINGS := ["difficulty", "custom_difficulty", "skill_checks", "combat_log", "force_physics", "move_cancels_attack",
		"pause_on_fight", "pause_on_ally_down", "pause_on_mine", "pause_on_low_health", "camera_follow", "camera_context",
		"film_shots", "lore_cards", "effects", "saber_trails"]
## the code for how things are now
static func make() -> String:
	return ""
static func encode(setup: Dictionary) -> String:
	return ""
## the setup a code holds, or {} if it isn't one
static func decode(code: String) -> Dictionary:
	return {}
## what using [setup] would do: {"on": [names], "off": [names], "missing": [[id, version]], "older": [[name, have, want]],
## "settings": [keys that change]}
static func preview(setup: Dictionary) -> Dictionary:
	return {}
## turns the code's mods on (and the rest off) in its order, sets their settings and the game's, and applies them now.
## Mods it names that aren't installed are left out. Returns the names that need a restart (KotorMods.apply_changes).
static func apply(setup: Dictionary) -> Array:
	return []
