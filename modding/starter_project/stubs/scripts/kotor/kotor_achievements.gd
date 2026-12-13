# A stub of the game's scripts/kotor/kotor_achievements.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorAchievements
extends RefCounted
const FILE := "achievements.json"
const LIST := {
	"first_steps": ["First Steps", "Wake on Peragus.", 1, false, "Story"],
	"the_harbinger": ["The Harbinger", "Board the Harbinger.", 1, true, "Story"],
	"ebon_hawk": ["Aboard the Ebon Hawk", "Set foot on the Ebon Hawk.", 1, true, "Story"],
	"citadel": ["Citadel Station", "Arrive on Telos.", 1, true, "Story"],
	"peragus_explorer": ["Peragus, Every Corner", "Visit every area of Peragus.", 7, false, "Story"],
	"first_blood": ["First Blood", "Beat an enemy.", 1, false, "Combat"],
	"veteran": ["Veteran", "Beat 100 enemies.", 100, false, "Combat"],
	"warlord": ["Warlord", "Beat 500 enemies.", 500, false, "Combat"],
	"critical": ["Critical Thinking", "Land 25 critical hits.", 25, false, "Combat"],
	"big_hitter": ["Big Hitter", "Deal 50 damage in one blow.", 1, false, "Combat"],
	"bladework": ["Bladework", "Beat 50 enemies with a lightsaber.", 50, false, "Combat"],
	"force_adept": ["Force Adept", "Use the Force 50 times.", 50, false, "Combat"],
	"master_victor": ["Unflinching", "Beat 25 enemies on Master difficulty.", 25, false, "Combat"],
	"rising": ["Rising", "Reach level 5.", 1, false, "Growth"],
	"seasoned": ["Seasoned", "Reach level 10.", 1, false, "Growth"],
	"craftsman": ["Craftsman", "Fit 5 upgrades at a workbench.", 5, false, "Growth"],
	"lock_breaker": ["Lock Breaker", "Open 10 locks.", 10, false, "Skills"],
	"demolitions": ["Demolitions Expert", "Set 5 mines.", 5, false, "Skills"],
	"slicer": ["Slicer", "Win 5 slicing or lock minigames.", 5, false, "Skills"],
	"hidden_things": ["Hidden Things", "Find a hidden cache.", 1, false, "Exploring"],
	"treasure_hunter": ["Treasure Hunter", "Find 15 hidden caches.", 15, false, "Exploring"],
	"scavenger": ["Rummager", "Open 50 containers.", 50, false, "Exploring"],
	"naturalist": ["Naturalist", "Beat 10 kinds of enemy.", 10, false, "Exploring"],
	"xenobiologist": ["Xenobiologist", "Beat 25 kinds of enemy.", 25, false, "Exploring"],
	"card_sharp": ["Card Sharp", "Win a match of pazaak.", 1, false, "Games"],
	"pazaak_champion": ["Pazaak Champion", "Win 10 matches of pazaak.", 10, false, "Games"],
	"swoop_racer": ["Swoop Racer", "Finish a swoop race.", 1, false, "Games"],
	"gunner": ["Gunner", "Finish a turret fight.", 1, false, "Games"],
	"company": ["Good Company", "Have someone join your party.", 1, false, "Party"],
	"close_bond": ["Close Bond", "Raise a companion's influence to 90.", 1, true, "Party"],
	"teamwork": ["Teamwork", "Pull off a party combo.", 1, false, "Party"],
	"in_concert": ["In Concert", "Pull off 15 party combos.", 15, false, "Party"],
}
const PERAGUS := ["101per", "102per", "103per", "104per", "105per", "106per", "107per"]
static var extra: Dictionary[String, Array]
static func path() -> String:
	return ""
static func all() -> Dictionary:
	return {}
static func data() -> Dictionary:
	return {}
static func earned(id: String) -> bool:
	return false
static func progress(id: String) -> int:
	return 0
static func advance(id: String, by := 1, at_least := -1) -> bool:
	return false
static func reset() -> void:
	pass
static func hook_into(mods: KotorMods) -> void:
	pass
