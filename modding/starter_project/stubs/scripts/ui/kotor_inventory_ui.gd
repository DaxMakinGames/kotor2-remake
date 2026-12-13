# A stub of the game's scripts/ui/kotor_inventory_ui.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorInventoryUI
extends KotorMenuPage
const SCENE := "res://scenes/ui/inventory.tscn"
const IN_SLOT := "ON HOTBAR"
const SLOT_KEYS := {"med": &"use_medpac", "shield": &"use_shield", "grenade": &"use_grenade"}
const WEAPONS := "WEAPONS"
const ARMOR := "ARMOR"
const OTHER := "OTHER"
const SECTION_ORDER := [WEAPONS, ARMOR, "MEDICAL", "GRENADES AND MINES", "TOOLS", "GEAR", "UPGRADES", "PARTS", "DATAPADS", OTHER]
const SECTION_OF := {
	"medical": "MEDICAL", "adrenaline": "MEDICAL", "combat_shots": "MEDICAL", "stimulant": "MEDICAL", "droid_repair": "MEDICAL",
	"grenade": "GRENADES AND MINES", "trap": "GRENADES AND MINES", "mine": "GRENADES AND MINES", "thermal": "GRENADES AND MINES",
	"spike": "TOOLS", "computer": "TOOLS", "security": "TOOLS", "repair": "TOOLS",
	"mask": "GEAR", "gauntlet": "GEAR", "belt": "GEAR", "forearm": "GEAR", "implant": "GEAR", "stealth": "GEAR",
	"upgrade": "UPGRADES", "droid": "UPGRADES",
	"component": "PARTS", "chemical": "PARTS",
	"data_pad": "DATAPADS",
	"armor": ARMOR, "clothing": ARMOR, "robe": ARMOR, "flight_suit": ARMOR,     # armour the game has no model for here yet
}
const FILTERS := {"All": [], "Weapons": [WEAPONS], "Armor": [ARMOR], "Usable": ["MEDICAL", "GRENADES AND MINES"],
		"Gear": ["GEAR", "TOOLS"], "Upgrades": ["UPGRADES", "PARTS"], "Junk": []}
const SORTS := ["Name", "Value", "Newest"]
const JUNK := "JUNK"
const NEW := "NEW"
const WEIGHTS := {"Defense": 3.0, "Attack": 3.0, "Damage": 2.0, "Vitality": 0.4, "Force": 0.3}
const DICE_WEIGHT := 0.25            # per tenth of a point of average damage dice
const SAVE_WEIGHT := 1.0
const ABILITY_WEIGHT := 0.8
const SKILL_WEIGHT := 0.4
var compact
const ROW_HEIGHT := 56.0
const COMPACT_HEIGHT := 34.0
const HEAD_HEIGHT := 22.0
const HINT_KEYS := "Click or Enter to equip, or to put in an action slot    V or X changes who    J or right-click marks junk    Q and E change page    I or Esc to close"
const HINT_PAD := "A equips    L3 changes who    Y marks junk    LT and RT filter    R3 sorts    X equips better    LB and RB change page    B closes"
func member_key() -> String:
	return ""
func show_for(member: String, slot := "") -> void:
	pass
static func section_of(resref: String, kind: String) -> String:
	return ""
static func change_words(change: Array) -> String:
	return ""
static func arrow_texture(up: bool) -> Texture2D:
	return null
static func side_by_side(key: String, slot: String, resref: String) -> String:
	return ""
func toggle_junk(resref: String) -> void:
	pass
func step_filter(by: int) -> void:
	pass
static func better_gear(key: String) -> Dictionary:
	return {}
const ARMOR_FEATS := {"Armor_Class_4": 5, "Armor_Class_5": 5, "Armor_Armd_Flight_Suit": 5, "Armor_Class_6": 6,
		"Armor_Class_7": 6, "Armor_Class_8": 4, "Armor_Class_9": 4}
const WEAPON_FEATS := [["Lightsaber", 43], ["Pistol", 39], ["Hold_Out", 39], ["Rifle", 40], ["Carbine", 40], ["Bowcaster", 40],
		["Sword", 44], ["Baton", 44], ["Staff", 44], ["Vibro", 44], ["Axe", 44], ["Pike", 44], ["Blade", 44], ["Club", 44], ["Cutter", 44]]
const PROFICIENCY_ALL := 93
static func suits(key: String, resref: String) -> bool:
	return false
static func gear_score(changes: Array) -> float:
	return 0.0
const FIGURE_LAYER := 20              # a render layer only the chosen member is on while the page is open (the camera sees only it)
const FIGURE_DISTANCE := 4.1
const FIGURE_HEIGHT := 0.92           # the camera's aim, a little under the chest
const DRAG_TURN := 0.01
const FIGURE_AMBIENT := 0.6           # at least this much of the level's ambient light on them, so no one stands in silhouette
const LEFT_SLOTS := ["head", "implant", "armor", "gauntlet"]
const RIGHT_SLOTS := ["right_hand", "weapon_set_other", "right_arm", "left_arm", "belt"]
