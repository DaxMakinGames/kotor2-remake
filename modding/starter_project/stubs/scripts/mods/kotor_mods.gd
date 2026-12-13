# A stub of the game's scripts/mods/kotor_mods.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorMods
extends Node
const CONFIG := "user://mods.cfg"
const MANIFEST := "mod.json"
const API_VERSION := 1                 # mod.json "api": raised when a hook changes in a way that breaks mods
## every hook, so a mod asking for one that doesn't exist is told at once. modifier: fn(value, ctx) -> value.
## event: fn(...) with these arguments.
const HOOKS := {
	# game flow
	&"game_started": ["event", "new_game: bool"],
	&"level_loaded": ["event", "module: String"],
	&"level_leaving": ["event", "module: String, to: String"],
	&"heartbeat": ["event", "seconds: float  (every 6 s round, not during conversations)"],
	&"paused": ["event", "open: bool"],
	&"run_finished": ["event", "(no arguments): the end of what's playable (the demo's end screen)"],
	# combat and survival
	&"attack_bonus": ["modifier", "int; ctx {attacker, target}"],
	&"defense": ["modifier", "int; ctx {victim}"],
	&"can_attack": ["modifier", "bool, whether this attack happens; ctx {attacker, target, weapon}"],
	&"attack_made": ["event", "attacker: Node3D, target: Node3D, hits: bool"],
	&"deflect_chance": ["modifier", "float 0-1, a ranged hit turned aside; ctx {victim, attacker}"],
	&"deflected": ["event", "victim: Node3D, attacker: Node3D, damage: int  (the bolt it would have done)"],
	&"damage_dealt": ["modifier", "int; ctx {attacker, victim, type}"],
	&"damaged": ["event", "attacker: Node3D, victim: Node3D, amount: int"],
	&"died": ["event", "who: Node3D, killer: Node3D"],
	&"player_down": ["event", "(no arguments)"],
	&"regen_rate": ["modifier", "float, health per second out of combat; ctx {who}"],
	&"shield_rate": ["modifier", "float, shield per second; ctx {}"],
	&"heal_amount": ["modifier", "int; ctx {item, who}"],
	&"enemy_think": ["modifier", "float, seconds between the enemies' decisions; ctx {}"],
	&"npc_scene": ["modifier", "String, the scene a creature is made from (or a PackedScene); ctx {resref, appearance_id, body, instance}"],
	&"npc_spawned": ["event", "npc: Node3D  (a KotorNPC, placed and built)"],
	# character and progress
	&"xp_award": ["modifier", "int; ctx {source: \"kill\" or \"story\", victim (a kill's)}"],
	&"skill": ["modifier", "int; ctx {key, skill}"],
	&"force_cost": ["modifier", "int; ctx {key, power}"],
	&"level_up": ["event", "key: String, level: int"],
	&"item_added": ["event", "resref: String, count: int"],
	&"item_removed": ["event", "resref: String, count: int"],
	&"can_equip": ["modifier", "bool; ctx {key, slot, resref}"],
	&"crafting_cost": ["modifier", "int; ctx {station, item}"],
	# story and world
	&"conversation_started": ["event", "conv: String, owner: Node"],
	&"conversation_ended": ["event", "conv: String"],
	&"global_changed": ["event", "name: String, value: Variant"],
	&"door_opened": ["event", "door: Node3D"],
	&"container_opened": ["event", "container: Node3D"],
	&"script_run": ["event", "script_name: String, owner: Node"],
	&"can_load": ["modifier", "bool, whether Load is offered in the pause menu; ctx {}"],
	&"journal_updated": ["event", "quest: String, state: int  (a quest's entry in the journal changed)"],
	# companions and alignment
	&"influence_change": ["modifier", "int, how much a companion's influence moves; ctx {npc, influence, template}"],
	&"influence_changed": ["event", "npc: int, influence: int, amount: int  (after it moved, within 0 to 100)"],
	&"tactics_changed": ["event", "key: String  (a companion's role or one of its tactics changed)"],
	&"lore_found": ["event", "lore_name: String  (a conversation named it for the first time)"],
	&"swoop_upgrade_cost": ["modifier", "int; ctx {slot, level}"],
	&"swoop_upgraded": ["event", "slot: int, level: int"],
	&"alignment_change": ["modifier", "int, how far an alignment shifts (+ the light side, - the dark); ctx {who, alignment}"],
	&"alignment_changed": ["event", "who: String, alignment: int, amount: int  (who: \"player\" or a companion's template)"],
	&"dark_stage": ["modifier", "int 0-4, how deep the dark side's marks show on the player's face; ctx {alignment}"],
	# lightsabers and forms
	&"form_bonus": ["modifier", "float, one of a form's numbers (attack, defense, deflect, threat...); ctx {who, what}"],
	&"form_changed": ["event", "key: String, kind: String, power: int  (\"saber\" or \"force\"; -1 when dropped)"],
	# stores and minigames
	&"store_price": ["modifier", "int, an item's price; ctx {store, resref, buying: bool}"],
	&"store_bought": ["event", "store: String, resref: String, price: int"],
	&"store_sold": ["event", "store: String, resref: String, price: int"],
	&"minigame_started": ["event", "kind: String  (\"turret\", \"swoop\" or \"pazaak\")"],
	&"minigame_finished": ["event", "kind: String, result: int  (the minigame's own result: for pazaak, 1 won or 0 lost)"],
	# combat details (0.9.26)
	&"critical_range": ["modifier", "Array [threat, multiplier]: threat 1 is a natural 20, 2 is 19-20, 0 never; ctx {attacker, target}"],
	&"critical_hit": ["event", "attacker: Node3D, victim: Node3D, multiplier: int"],
	&"saving_throw": ["modifier", "int, a Fortitude, Reflex or Will save bonus; ctx {who, which (0 Fortitude, 1 Reflex, 2 Will)}"],
	&"effect_seconds": ["modifier", "float, how long a timed effect (stun, poison, a buff...) lasts; ctx {who, kind, amount}"],
	&"effect_applied": ["event", "who: Node3D, kind: String, seconds: float  (0 for one that lasts or is instant)"],
	&"grenade_effect": ["modifier", "Dictionary, what a grenade does: damage, droid_damage, radius, dc, save, hold, poison...; ctx {resref}"],
	&"mine_set": ["event", "mine: Area3D, type: int  (the player set one from a kit)"],
	# skills and checks (0.9.26)
	&"skill_check": ["modifier", "int, the total (d20 + bonuses) of a check outside combat; ctx {who, skill, dc, what}"],
	&"skill_checked": ["event", "who: Node, skill: String, total: int, dc: int, passed: bool"],
	&"dialogue_check": ["modifier", "bool, whether a conversation's line or reply shows; ctx {conv, script, params, owner}"],
	# enemy AI (0.9.26)
	&"enemy_target": ["modifier", "Node3D or null, who an enemy fights (return false to stand down); ctx {enemy, choices}"],
	&"target_score": ["modifier", "float, how much an enemy wants a target (lower is likelier); ctx {enemy, target}"],
	&"enemy_action": ["modifier", "String: \"\" the game's, \"attack\", \"ability\", \"wait\" or \"handled\" (the mod queued one); ctx {enemy, target}"],
	&"enemy_power": ["modifier", "int, the Force power an enemy uses (-1 none); ctx {enemy, target, powers}"],
	# party and loot (0.9.26)
	&"companion_target": ["modifier", "Node3D or null, who a companion fights (return false to hold off); ctx {member, leader}"],
	&"companion_action": ["modifier", "String: \"\" the game's, \"attack\", \"wait\" or \"handled\"; ctx {member, target}"],
	&"companion_power": ["modifier", "int, the Force power a companion uses (-1 none); ctx {member, target, powers}"],
	&"can_join_party": ["modifier", "bool, whether a companion can be picked at party select; ctx {npc, template}"],
	&"party_changed": ["event", "members: Array  (the party's templates, after a change)"],
	&"container_loot": ["modifier", "Array of {id, resref, count}, what's left in a container; ctx {container, key}"],
	&"upgrade_fitted": ["event", "item: String, upgrade: String, made: String  (upgrade \"\" when one was taken out)"],
	&"item_text": ["modifier", "String, an item's description where it's shown; ctx {resref}"],
	# gameplay overhaul (0.9.26)
	&"power_cast": ["event", "caster: Node3D, power: int, target: Node3D  (a Force power was used)"],
	&"bestiary_updated": ["event", "kind: String, count: int  (an enemy of that kind beaten, counted)"],
	&"achievement_earned": ["event", "id: String, name: String"],
	&"combo": ["event", "id: String, first: Node3D, second: Node3D, target: Node3D  (a party combo landed)"],
	&"combo_damage": ["modifier", "int, a party combo's extra damage; ctx {id, first, second, target}"],
	&"cache_found": ["event", "module: String, index: int  (a hidden cache was found)"],
	&"cache_loot": ["modifier", "Array of {resref, count}, what a hidden cache holds; ctx {module, index}"],
	&"position_edge": ["modifier", "Dictionary {attack, damage, defense, takedown, multiplier, words}, what flanking, cover or a takedown gives an attack; ctx {attacker, victim}"],
	&"mastery_points": ["modifier", "int, mastery points an action earns; ctx {key, track}"],
	&"mastery_rank": ["event", "key: String, track: String, rank: int  (a weapon kind or form reached a new rank)"],
	&"unique_drop_chance": ["modifier", "float 0-1, the odds named gear turns up; ctx {source: enemy/cache}"],
	&"unique_found": ["event", "id: String, resref: String  (named gear found)"],
	&"bounty_taken": ["event", "contract: Dictionary  (taken at a bounty board)"],
	&"bounty_reward": ["modifier", "Array [credits, parts] a finished bounty pays; ctx {contract}"],
	&"bounty_done": ["event", "contract: Dictionary  (its last target beaten)"],
	&"ambush_chance": ["modifier", "float 0-1, the odds bounty hunters come as an area is entered; ctx {module}"],
	&"ambush": ["event", "hunters: Array  (they came, leader first)"],
	&"squad_role": ["modifier", "String, an enemy's squad role (shooter, flanker, leader, fighter; \"\" for the old ways); ctx {enemy, squad}"],
	&"squad_order": ["event", "enemy: Node3D, order: String, target: Node3D  (rally, fall_back, patch_up, back_off, cover, flank)"],
	&"force_throw": ["modifier", "float, metres a Force shove throws someone; ctx {target, caster}"],
	&"force_slam": ["event", "who: Node3D, what: String, damage: int  (wall, ledge, body)"],
	&"echo_kind": ["modifier", "String, what a Force Echo shows (struggle, hiding, voice); ctx {module, index}"],
	&"mod_error": ["event", "mod_id: String, text: String  (the first error from a mod's own scripts this session)"],
	&"force_echo": ["event", "module: String, index: int, kind: String  (a Force Echo seen and spent)"],
	&"use_minigame": ["modifier", "bool, whether a lock, terminal or repair is a minigame rather than the dice; ctx {kind, dc}"],
	# batch 12-13
	&"store_restock": ["modifier", "Array of resrefs, a store's stock after it restocks; ctx {store}"],
	&"haggle_roll": ["modifier", "int, a haggle's total (d20 + Persuade + Charisma); ctx {store, dc}"],
	&"faction_points": ["modifier", "int, a change in standing with a faction; ctx {faction, why}"],
	&"faction_changed": ["event", "faction: String, points: int, rank: String  (its rank changed)"],
	&"lesson_mark": ["modifier", "int, marks toward one of Kreia's lessons; ctx {lesson, why}"],
	&"lesson_learned": ["event", "id: String  (one of Kreia's lessons learned)"],
	&"smuggling_pay": ["modifier", "int, credits a delivered smuggling run pays; ctx {run}"],
	&"smuggling_search": ["modifier", "float 0-1, the odds cargo is searched on arriving; ctx {run, module}"],
	&"smuggling_done": ["event", "run: Dictionary, delivered: bool  (delivered, or lost to a search)"],
	&"roadside_chance": ["modifier", "float 0-1, the odds of a random encounter as an area is entered; ctx {module}"],
	&"roadside_event": ["event", "id: String, choice: String  (a random encounter and what was chosen)"],
	&"sim_score": ["modifier", "int, a combat simulator run's score; ctx {challenge, wave, time}"],
	&"guard_answer": ["modifier", "String, how the leader's dodge, block or parry answers a blow (\"\", dodged, parried, blocked, deflect); ctx {attacker, victim}"],
	&"class_signature": ["modifier", "String, a character's class signature id (veteran, evasive, opportunist, bulwark, focus, resolve, \"\"); ctx {key}"],
	&"area_discovered": ["event", "module: String  (an area entered for the first time)"],
	&"area_cleared": ["event", "module: String  (everything in an area found)"],
	&"area_reward": ["modifier", "Array [credits, parts] for clearing an area; ctx {module}"],
	&"chronicle_noted": ["event", "entry: Dictionary  (a choice kept: module, speaker, said, marks)"],
	&"ng_plus_carry": ["modifier", "Dictionary, what a New Game Plus carries over (level, xp, inventory, credits...); ctx {from}"],
	&"ng_plus_scale": ["modifier", "int, levels enemies gain in New Game Plus; ctx {cycle}"],
	&"order_given": ["event", "order: String, members: Array  (from the order wheel: attack, defend, hold, follow, regroup, stay_out)"],
	&"sim_done": ["event", "challenge: String, score: int, medal: int  (a simulator run ended)"],
}
var mods: Array
var found: Array
var options: Array
var new_game_choices: Array
var script_functions
var config_path
var new_game_picks
var items
var armor
var texture_overrides
var model_overrides
var sound_overrides
var conversation_overrides
var mod_actions
var mod_checks
var mod_stores
var characters
var item_overrides
const PROJECT_ITEMS := "res://data/items/"
var door_links
var planets
var level_folders
var rule_overrides: Array[KotorRuleDef]
var level_overrides: Dictionary[String, KotorLevelDef]
var conversation_patch_files: Dictionary[String, Array]
var extra_folders: Array
var only_extra
## Safe mode: when the last session crashed with mods on, they aren't loaded at the next start until the player says
## (the title screen asks: safe_mode_offer). The running marker (KotorBuild.RUNNING) records the mods on and the one
## loading, so the question can name it. Not when running from the editor, where stopping the game looks like a crash.
var watch_crashes
## Hot reload: a folder mod whose files change is taken out and loaded again, as it is, while the game runs. On when the
## game is started with --mods-from=<folder> (the mod starter project's Run in game), or from the Mods screen.
var watch_files
var reloaded_count
signal mod_reloaded(mod_id: String, ok: bool)
const WATCH_EVERY := 1.0
var from_args: Array[String]
var safe_mode_offer
var safe_mode
## [last]: the previous session's running marker, still there because it didn't quit properly
func check_last_run(last: Dictionary) -> void:
	pass
## the player chose to keep mods off for now (the Mods screen can still load them)
func start_safe_mode() -> void:
	pass
## the player chose to load their mods after all
func leave_safe_mode() -> void:
	pass
## tests keep their own on/off and settings, so the player's stay as they are
func use_config(path: String) -> void:
	pass
## takes every mod out and loads again from the folders, as at startup
func reload() -> void:
	pass
func search_folders() -> Array:
	return []
func scan() -> void:
	pass
func entry(mod_id: String) -> Dictionary:
	return {}
func order() -> Array:
	return []
## on unless the player turned it off; a mod whose mod.json says "default_on": false starts off until they turn it on
func is_enabled(mod_id: String) -> bool:
	return false
## Turning a mod on turns on the mods it needs (mod.json "requires") that are installed; turning one off turns off the
## mods that need it. Returns the other mods switched with it, for the Mods screen to say.
func set_enabled(mod_id: String, on: bool) -> Array[String]:
	return []
## why [mod_id] can't load for want of other mods: each "needs Power Cells, which isn't installed" and so on. [on] is
## the mods that can load (default: those switched on with no problems)
func unmet_needs(mod_id: String, on: Array = []) -> Array[String]:
	return []
func set_order(ids: Array) -> void:
	pass
## the mods that are on, in the order they load: the player's order, moved where load_after and load_before ask
func load_order() -> Array:
	return []
## ids in an order that keeps every mod.json's "load_after" and "load_before", otherwise as close to the order given as
## it can. Rules naming a mod that isn't in ids are ignored; a loop between rules is broken by the order given.
func sorted_by_rules(ids: Array) -> Array:
	return []
## "Find best order" on the Mods screen: every mod found, sorted by the rules in their mod.json files, then saved
func use_best_order() -> Array:
	return []
func collection_names() -> Array:
	return []
## saves the mods that are on now, and the order, as a collection called name (replacing one with that name)
func save_collection(name: String) -> void:
	pass
## turns on the collection's mods and only those, in its order (mods found since go last); false if there's none
func use_collection(name: String) -> bool:
	return false
func delete_collection(name: String) -> void:
	pass
## the collection last saved or chosen, or ""
func current_collection() -> String:
	return ""
## the mods a collection turns on, or [] if there's none called that
func collection_mods(name: String) -> Array:
	return []
## A mod's picture as a texture, whether the mod is on or off: a .zip mod's is read straight from the zip, so it shows
## before the mod is mounted. null if it isn't there. Cached.
func mod_picture(mod_id: String, relative: String) -> Texture2D:
	return null
## one of a mod's files, whether it's on or off, a folder or a .zip (read straight from the zip): empty if it isn't there
func mod_file(mod_id: String, relative: String) -> PackedByteArray:
	return PackedByteArray()
## the files in one of a mod's folders, whether it's on or off, a folder or a .zip
func mod_files_in(mod_id: String, relative_dir: String) -> PackedStringArray:
	return PackedStringArray()
## what's wrong with a mod, in plain words (KotorModChecker): each {level: "error" or "warning", text}
func check_mod(mod_id: String) -> Array:
	return []
## What kinds of mod it is, for the Mods screen's filter: its mod.json "tags", and what its fields show it does
const KIND_FIELDS := {"textures": "Textures", "models": "Models", "sounds": "Sounds and voices", "conversations": "Conversations",
		"conversation_patches": "Conversations", "levels": "Levels", "rule_overrides": "Rules", "new_rules": "Rules",
		"companions": "Companions", "theme": "Look", "level_settings": "Look"}
func kinds_of(mod_id: String) -> Array[String]:
	return []
## every kind among the mods found, sorted
func all_kinds() -> Array[String]:
	return []
## a mod's links (mod.json "links": {"Nexus page": "https://..."}): only web addresses, label -> address
func links_of(mod_id: String) -> Dictionary[String, String]:
	return {}
## what changed in a mod's versions (mod.json "changelog"): a text file in the mod ("CHANGELOG.md"), or
## {"1.1.0": "what changed", ...}. Newest first, as text; "" if it has none.
func changelog_of(mod_id: String) -> String:
	return ""
## the mod's icon (mod.json "icon"), or null
func mod_icon(mod_id: String) -> Texture2D:
	return null
## the mod's gallery (mod.json "pictures"), the ones that could be read
func mod_gallery(mod_id: String) -> Array:
	return []
## what's wrong between the mods that are on: [text], shown on the Mods screen
func conflicts() -> Array:
	return []
## what clashes with [mod_id] among the mods that are on, for the Mods screen: each {other, kind, text}. kind is
## "conflict" (one of them says it doesn't work with the other), "files" (both replace the same textures, models,
## sounds or conversations: the later in load order wins) or "hook" (both change the same number: they stack, the later
## has the last word). An off mod is checked against the ones that are on, to warn before it's switched on.
func conflicts_of(mod_id: String) -> Array:
	return []
func load_all() -> void:
	pass
func get_mod(mod_id: String) -> KotorMod:
	return null
## takes a mod out: its hooks, options and choices go with it (its files stay mounted until the game restarts)
func unload(mod_id: String) -> void:
	pass
## The Mods screen's choices, now, with no restart: every loaded mod is taken out and the chosen ones are loaded again
## in their load order, so hook chains run in the order the player set. Returns the names of changed mods whose mod.json
## says "needs_restart": true (one that changes something taking it out can't undo), for the screen to offer a restart.
func apply_changes() -> Array:
	return []
## [mod_id] taken out and loaded again from its files (mod.json, scripts and data read afresh), keeping its place in
## the load order. Whether it loaded. Its hooks are back once its _mod_ready has run.
func reload_mod(mod_id: String) -> bool:
	return false
## where the player's own mods go: beside the game (or user://mods when running in the editor); a test's own folder
func own_folder() -> String:
	return ""
## takes one hook function out again (the hook playground's, or a mod's own on second thoughts)
func remove_hook(hook_name: StringName, fn: Callable) -> void:
	pass
func add_modifier(hook_name: StringName, fn: Callable, mod: KotorMod = null) -> void:
	pass
func add_listener(event: StringName, fn: Callable, mod: KotorMod = null) -> void:
	pass
## the game asks: each mod's modifier gets the value in load order and returns it, changed or not
func modify(hook_name: StringName, value: Variant, ctx := {}) -> Variant:
	return null
## the game tells: every mod listening hears it
func emit(event: StringName, args := []) -> void:
	pass
## an item's description as the screens show it, after the mods' item_text modifiers
func item_text(resref: String, text: String) -> String:
	return ""
signal ui_extended                     # a mod added or took away a HUD widget or a menu tab: the HUD redraws its own
const MOD_PAGE := "mod:"               # a mod's menu page's name: "mod:<mod id>/<title>"
const HUD_CORNERS := ["top_left", "top_center", "top_right", "bottom_left", "bottom_right"]
var hud_widgets: Array[Dictionary]
var menu_tabs: Array[Dictionary]
func add_hud_widget(mod_id: String, key: String, make: Variant, corner: String) -> void:
	pass
func remove_hud_widget(mod_id: String, key: String) -> void:
	pass
func add_menu_tab(mod_id: String, title: String, make: Variant) -> String:
	return ""
func menu_tab(page: String) -> Dictionary:
	return {}
## a mod's UI made: [make] is a PackedScene, a scene's path (res:// or inside the mod), or a Callable that returns a
## Control. null (with a warning) if it makes nothing usable.
func make_ui(make: Variant, mod_id := "") -> Control:
	return null
const COMPANION_SLOTS := 100          # their party slots start here (the game's are 0 to 11)
var companions: Dictionary[String, Dictionary]
var quests: Dictionary[String, Dictionary]
func add_companion(mod_id: String, key: String, def: Dictionary) -> int:
	return 0
func companion_slot(resref: String) -> int:
	return 0
func companion_at(slot: int) -> String:
	return ""
func companion_barks(resref: String) -> Variant:
	return null
## the instance a mod's companion is made from (its character's template)
func companion_instance(resref: String) -> Dictionary:
	return {}
## a saved mod companion's look as the mod gives it now (its appearance number is handed out as mods load)
func refresh_instance(inst: Dictionary) -> void:
	pass
## brings a mod's companion into the party: they can be picked at party select from now on and, with [join_now], come
## along at once if there's room (otherwise they wait to be picked). The node if they came.
func recruit_companion(mod_id: String, key: String, join_now: bool) -> Node3D:
	return null
var power_functions: Dictionary[int, Array]
func power_function(id: int) -> Callable:
	return Callable()
var template_ais: Dictionary[String, Array]
const AI_META := &"mod_ai"
## the KotorAI fighting for [creature]: its own (set_ai), else its template's, else null (the game's)
func ai_of(creature: Node) -> KotorAI:
	return null
func set_ai(creature: Node, ai: KotorAI) -> void:
	pass
func set_template_ai(mod_id: String, resref: String, ai: KotorAI) -> void:
	pass
## A skill check outside combat: the total ([total], the roll and the bonuses) after the mods' skill_check modifiers,
## and skill_checked heard with whether it passed [dc]. [skill] is its name in lower case ("security", "demolitions",
## "awareness"...), [what] the kind of try ("lock", "set_mine", "disarm_mine", "notice").
func skill_check(who: Node, skill: String, total: int, dc: int, what: String) -> int:
	return 0
func has_hooks(hook_name: StringName) -> bool:
	return false
func add_script_function(function_name: String, fn: Callable, mod: KotorMod = null) -> void:
	pass
## a new item. data: name, text, base (baseitems.2da row), icon (a file), cost, props, tag; armor also "worn":
## {"body": letter, "texture_files": {"male": file, "female": file}}. Never an existing resref: mods add, not replace.
func add_item(mod_id: String, resref: String, data: Dictionary) -> bool:
	return false
## gives one of a mod's items (or any item) to the party, with its name and description
func give_item(resref: String, count := 1) -> void:
	pass
## a picture file of a mod's (a path in its folder or res://mods/...), as a texture with mipmaps; null if it can't be read
func texture(path: String) -> Texture2D:
	return null
static func is_file(name: String) -> bool:
	return false
## A mod's mod.json can name a folder for each kind; every file in it replaces the game's one with the same name (lower
## case, no extension), wherever it's used. Later mods in the load order win. Only names are gathered here: each file is
## read when the game first asks for it (never all at once: bulk-loading audio has crashed the project).
##   "textures": pictures for rooms, lightmaps, props, characters, weapons
##   "models": .glb/.gltf (or a packed mod's .tscn/.scn) for rooms, props, bodies, heads, weapons
##   "sounds": .ogg/.wav/.mp3 for voice lines, sound effects and music
##   "conversations": .dialogue files (Dialogue Manager's format, as tools write them into import/kotor/dialogue)
const OVERRIDE_KINDS := {
	"textures": ["png", "webp", "jpg", "jpeg", "tga"],
	"models": ["glb", "gltf", "tscn", "scn"],
	"sounds": ["ogg", "wav", "mp3"],
	"conversations": ["dialogue"],
}
const FACTIONS := {"friendly": 2, "neutral": 5, "hostile": 1}
func add_character(mod_id: String, key: String, def: Dictionary) -> int:
	return 0
func spawn_character(mod_id: String, key: String, where: Variant, facing: Variant) -> Node3D:
	return null
## where a door leads, when a mod has linked it elsewhere: [level, waypoint], or [] for the door's own
func door_link(module: String, door_tag: String) -> Array:
	return []
func add_planet(mod_id: String, key: String, def: Dictionary) -> void:
	pass
func set_planet_open(key: String, open: bool) -> void:
	pass
## a mod's change to one of the game's feats, powers, classes or creatures (KotorRuleDef); later mods win
func replace_rule(mod_id: String, def: KotorRuleDef) -> void:
	pass
## a mod's settings for a level, in place of the project's (data/levels/<module>.tres); later mods win
func change_level(mod_id: String, def: KotorLevelDef, module := "") -> void:
	pass
## a mod's item that takes the place of one of the game's (KotorItemDef.replaces_game_item); later mods win
func replace_item(mod_id: String, def: KotorItemDef) -> void:
	pass
## Files two or more mods that are on both replace, for the Mods screen's conflict list: each {kind ("textures",
## "models", "sounds", "conversations"), name, mods (in load order), winner, picked (the player chose it, rather than
## load order)}
func file_clashes() -> Array[Dictionary]:
	return []
## [mod_id]'s version of a file wins over the other mods' whatever the load order; "" goes back to load order. Kept
## with the mod settings and in a collection saved after.
func set_winner(kind: String, name: String, mod_id: String) -> void:
	pass
## every pick of set_winner: "kind/name" -> mod id
func winners() -> Dictionary:
	return {}
var themed_by: Array[String]
func texture_override(name: String) -> Texture2D:
	return null
## the model a mod puts in place of the game's one at this path (by its name), or null
func model_override(path: String) -> PackedScene:
	return null
## a game model, or the mod's replacement for it: what the level loader and the character builder load models with
func model(path: String) -> PackedScene:
	return null
func has_model(path: String) -> bool:
	return false
## a model file read as it is (a mod level's rooms), kept once read
func read_model(file: String) -> PackedScene:
	return null
## the sound a mod puts in place of the game's one called name (a voice line's resref, an effect's, a music track's), or null
func sound_override(name: String) -> AudioStream:
	return null
## the conversation a mod puts in place of the game's one called name, or null. A packed mod's .dialogue is imported; a
## folder mod's is compiled from its text when first used.
## a mod changes part of [conv] (conversation_patches or patch_conversation)
func has_patches(conv: String) -> bool:
	return false
func patch_conversation(mod_id: String, conv: String, fn: Callable) -> void:
	pass
## [conv] with every mod's changes, in load order, made from [source] (the conversation's .dialogue as the game would
## read it), or from a mod's whole replacement if one has it. null when nothing could be read, or the changes left it
## unreadable (the log says why): the game then uses it unchanged.
func patched_conversation(conv: String, source: String) -> Resource:
	return null
## every mod's changes to [conv] laid on [text], in load order: files first for each mod, then its functions
func build_patch(conv: String, text: String) -> KotorConversationPatch:
	return null
## Dialogue Manager's resource for [text], or null (with what's wrong in the log) if it doesn't read
func compile_conversation(text: String, conv := "") -> Resource:
	return null
func conversation_override(name: String) -> Resource:
	return null
func add_option(mod_id: String, key: StringName, label: String, kind: int, default: Variant, low := 0.0, high := 1.0, step := 0.1) -> void:
	pass
func setting(mod_id: String, key: StringName) -> Variant:
	return null
func set_setting(mod_id: String, key: StringName, value: Variant) -> void:
	pass
func add_new_game_choice(mod_id: String, key: StringName, label: String, choices: Array, default_index := 0, text := "") -> void:
	pass
func choice(mod_id: String, key: StringName) -> Variant:
	return null
func set_choice(mod_id: String, key: StringName, value: Variant) -> void:
	pass
func save_data(mod_id: String) -> Dictionary:
	return {}
func set_save_version(mod_id: String, version: int) -> void:
	pass
func add_save_upgrade(mod_id: String, from_version: int, fn: Callable) -> void:
	pass
func mod_list() -> Array:
	return []
## what goes in a save: who made it, each mod's data, and this game's choices
func to_save() -> Dictionary:
	return {}
## a save is being loaded: put the mods' parts back, and say so if it was made with other mods
func from_save(data: Variant) -> String:
	return ""
func mods_differ_text(saved_list: Array) -> String:
	return ""
## a new game: every mod's data starts empty, and the choices are what the new-game screen picked
func new_game(choices := {}) -> void:
	pass
