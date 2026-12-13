# A stub of the game's scripts/mods/kotor_mod.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorMod
extends Node
var id
var info
var folder
## called once every mod is loaded, in load order
func _mod_ready() -> void:
	pass
## change a number or decision before the game uses it: fn(value, ctx: Dictionary) -> value
func hook(hook_name: StringName, fn: Callable) -> void:
	pass
## hear that something happened: fn(...) with the event's arguments
func on(event: StringName, fn: Callable) -> void:
	pass
## replace (or add) an NWScript function. fn(args: Array, vm, original: Callable) -> Variant
func script_function(function_name: String, fn: Callable) -> void:
	pass
## a setting on the Mods page of Options, kept between games. kind: TYPE_BOOL, TYPE_FLOAT or TYPE_INT
func add_option(key: StringName, label: String, kind: int, default: Variant, low := 0.0, high := 1.0, step := 0.1) -> void:
	pass
func setting(key: StringName) -> Variant:
	return null
## a choice made once, when a new game starts, and kept with that game's saves
func add_new_game_choice(key: StringName, label: String, choices: Array, default_index := 0, text := "") -> void:
	pass
func choice(key: StringName) -> Variant:
	return null
## this mod's part of the save: change it freely, it's written with every save and put back on load
func save_data() -> Dictionary:
	return {}
## the version of this mod's save data (1 until set): raise it when what save_data() holds changes shape, and give the
## step from the old version with upgrade_save, so saves made with the older mod still load right
func save_version(version: int) -> void:
	pass
## how to bring this mod's save data from [from_version] to the next: fn(data: Dictionary) -> void changes it in place.
## A save several versions behind goes through every step, in order, as it loads.
##   save_version(2)
##   upgrade_save(1, func(data): data["kills"] = {"total": data.get("kills", 0)})
func upgrade_save(from_version: int, fn: Callable) -> void:
	pass
## a new item, added alongside the game's (never replacing one): see KotorMods.add_item for the fields.
## File names in it (icon, texture_files) are in the mod's folder. Either add_item("ration", {...}) or, with an item
## made in the Inspector, add_item(load(mod_path("items/ration.tres"))): a KotorItemDef carries its own resref.
func add_item(item: Variant, data: Dictionary = {}) -> bool:
	return false
## every item made in the Inspector (KotorItemDef, .tres) in a folder of the mod: how many were added
func add_items_in(relative_folder: String) -> int:
	return 0
## a level's settings in place of the game's (KotorLevelDef, made in the Inspector: its name, light, fog and mood). Or
## name a folder of them in mod.json, "level_settings": "levels_settings", and they're read with no code.
func change_level(settings: KotorLevelDef) -> void:
	pass
## change one of the game's feats, powers, classes or creatures (a KotorFeatDef, KotorPowerDef, KotorClassDef or
## KotorCreatureDef made in the Inspector: its id and only the fields to change). Or name a folder of them in mod.json,
## "rule_overrides": "rules", and they're read with no code.
func replace_rule(def: KotorRuleDef) -> void:
	pass
func give_item(resref: String, count := 1) -> void:
	pass
## something a conversation of the mod's can do: a line with $> Kotor.act("name", ...) runs fn(params: Array, owner)
## (params: the five numbers and the string a .dialogue passes). Checked before the game's own scripts of that name.
func add_conversation_action(action_name: String, fn: Callable) -> void:
	pass
## a condition a conversation of the mod's can test: [if Kotor.cond("name", ...) /] asks fn(params: Array) -> bool
func add_conversation_check(check_name: String, fn: Callable) -> void:
	pass
## start a conversation: the game's or the mod's own (mod.json "conversations" folder), with owner speaking
func start_conversation(conv: String, owner: Node = null) -> bool:
	return false
## give whoever has this tag in the level a conversation of the mod's: talking to them starts it. Run it again from
## on(&"level_loaded", ...) to give it in every level they're in. How many it was given to.
func give_conversation(tag: String, conv: String) -> int:
	return 0
## a quest of the mod's in the journal: entries {state: text}, the planet it's grouped under
func add_quest(tag: String, quest_name: String, entries: Dictionary, planet := "") -> void:
	pass
## move a quest on (the journal shows its new entry, as AddJournalQuestEntry does)
func set_quest(tag: String, state: int) -> void:
	pass
## a store of the mod's: items as resrefs (sold for good) or {"resref", "infinite"}, the prices as the game's stores
## have them (markup: what it sells at, markdown: what it buys at, in percent of value)
func add_store(tag: String, store_name: String, items: Array, markup := 100, markdown := 55) -> void:
	pass
## open a store of the mod's (or one of the level's, by its tag)
func open_store(tag: String) -> void:
	pass
## A character of the mod's own, to place with spawn_character. [key] names it; [def] says what it is:
##   "name":         what it's called on screen
##   "tag":          its tag, for scripts, give_conversation and get_objects ("" = the key)
##   "appearance":   the game's appearance it starts from (its skeleton, animations and walk): 137 is a man in
##                   everyday clothes. Its body and head are this appearance's unless the mod gives its own:
##   "body", "head": a model of the mod's (its "models" folder, by file name without .glb) or another of the game's.
##                   A body of the mod's must keep the original skeleton's bone names, or the animations won't fit
##   "body_texture", "head_texture": a texture by name (the mod's "textures" folder, or the game's)
##   "conversation": a conversation it starts when you talk to it (the mod's own or the game's)
##   "faction":      "friendly" (the default), "neutral", "hostile", or the game's faction number
##   "hit_points", "level": how tough it is (defaults: 20 and 1)
##   "idle":         an animation it plays while it stands (looping), such as "dance"
## Returns the appearance number it was given. Call it from _mod_ready().
func add_character(key: String, def: Dictionary) -> int:
	return 0
## Puts a character of the mod's (add_character) in the level now. [where]: a waypoint's tag, a Vector3, a node to
## stand beside, or null for beside the player. [facing]: radians, or null to face the player. Returns it, or null when
## there's no level or no such place. Call it from on(&"level_loaded", ...) to have them there every visit.
func spawn_character(key: String, where: Variant = null, facing: Variant = null) -> Node3D:
	return null
## [who] plays an animation by name: one of the game's ("dance", "dance1", "bow", "greeting", "pause1"...) or one its body
## has. [seconds]: how long (0 = once through, -1 = until something else is asked of them). Lined up behind what they
## were doing, as a script's ActionPlayAnimation is. False if they can't play it.
func play_animation(who: Node3D, clip: String, seconds := 0.0, speed := 1.0) -> bool:
	return false
## [who] walks (or runs) to [where]: a waypoint's tag, a Vector3 or a node. Await it in a scene: await walk_to(...)
func walk_to(who: Node3D, where: Variant, run := false) -> void:
	pass
## [who] turns to face [target] (a node or a Vector3)
func face(who: Node3D, target: Variant) -> void:
	pass
## [who] says a line: a voice of the mod's ("sounds" folder, by name: "popstar_01") with the text over their head, and
## their mouth moving with it. Awaitable: it returns when the line's done (the voice's length, or long enough to read).
func say(who: Node3D, text: String, voice := "") -> void:
	pass
## waits, in a scene: await wait(1.5)
func wait(seconds: float) -> void:
	pass
## A scene of the mod's: the controls are held from begin_scene() until end_scene(), as in a cutscene. The camera can
## frame someone with show(who) and goes back to following the player at the end.
func begin_scene() -> void:
	pass
func end_scene() -> void:
	pass
## the camera on [who]: from in front, [distance] metres away, at their head's height ([wide]: the whole of them)
func show(who: Node3D, distance := 2.4, wide := false) -> void:
	pass
## the screen fades to black (or back, with to_black false) over [seconds]; awaitable
func fade(to_black: bool, seconds := 0.6) -> void:
	pass
## Goes to a level: one of the game's or one of a mod's ("levels" in mod.json), arriving at a waypoint ("" for its
## entry point). The same as walking through a door to it.
func travel(module: String, waypoint := "") -> void:
	pass
## A door in one of the game's levels (or a mod's) leads to [to_module] instead of where it went, arriving at
## [to_waypoint]. Its prompt says "Go to" that level's name.
func link_door(module: String, door_tag: String, to_module: String, to_waypoint := "") -> void:
	pass
## A planet of the mod's on the galaxy map. [def]:
##   "name", "text":   its name and what the map says about it
##   "icon":           a picture in the mod's folder (square; the map shows it round)
##   "at":             [x, y] on the game's 800 x 600 map, where its picture goes
##   "module", "waypoint": the level Travel takes you to, and where you arrive
## It's on the map, and can be chosen, from the start; set_planet_open(key, false) hides it until you open it.
func add_planet(key: String, def: Dictionary) -> void:
	pass
func set_planet_open(key: String, open: bool) -> void:
	pass
## a file in the mod's folder, for load(): mod_path("icons/bar.png")
## Changes part of the conversation [conv] (its name, as "101atton"): [fn] is given a KotorConversationPatch to change
## lines by their original ids (set_text, hide_reply, add_reply, add_check, add_action, go_to, add_nodes). Other mods
## can change the same conversation: each change is laid on the last, in load order. A conversation_patches folder
## in mod.json does the same from files.
func patch_conversation(conv: String, fn: Callable) -> void:
	pass
## A Control of the mod's on the HUD, in a [corner]: "top_left", "top_center", "top_right", "bottom_left" or
## "bottom_right". [scene] is a PackedScene, a scene's path in the mod ("ui/timer.tscn"), or a Callable returning a
## Control. It hides with the HUD (in conversations and scenes); it updates itself (its own _process). [key] names it,
## to take it away again or replace it.
func add_hud_widget(key: String, scene: Variant, corner := "top_right") -> void:
	pass
func remove_hud_widget(key: String) -> void:
	pass
## A page of the mod's own in the game menu, its tab after the game's (Character ... Map) with [title] on it. [scene] as
## for add_hud_widget; the Control fills the page under the tabs. If it has page_opened() and page_closed(), they're
## called as the page opens and closes. Returns the page's name ("mod:<id>/<title>").
func add_menu_tab(title: String, scene: Variant) -> String:
	return ""
## A companion of the mod's own: a full party member, picked at party select, with influence, equipment, levels, Force
## powers and their own conversation. [def] is add_character's (name, appearance, body, head, textures,
## conversation...) and:
##   "class": the class number (2 Scout, 3 Guardian...); "level", "abilities" [Str, Dex, Con, Int, Wis, Cha],
##   "skills" (eight ranks), "feats", "powers" (ids), "hit_points", "force_points", "alignment" (0-100),
##   "gear": {"armor": "a_light_x02", "right_hand": "g_w_blstrpstl001"}, "portrait": a picture (the mod's file
##   "portraits/sela.png" or a game icon's name), "influence" (where it starts, 50), "barks": another companion's set
##   of battle cries ("p_atton") or the mod's own {"battle": ["sela_battle1"], "pain": [...], "low_health": [...],
##   "dead": [...], "select": [...]} (sounds by name, from the mod's sounds folder).
## Their conversation is what talking to them starts: its opening's conditions mark it new on the HUD, as the game's
## companions'. Returns their party slot (100 and up), for influence and scripts. Call it from _mod_ready(), then
## recruit_companion when the story brings them in.
func add_companion(key: String, def: Dictionary) -> int:
	return 0
## brings the companion [key] in: pickable at party select from now on, and with [join_now] in the party at once if
## there's room. Their node, or null when they wait to be picked.
func recruit_companion(key: String, join_now := true) -> Node3D:
	return null
## What the Force power [power_id] does when cast, beyond its effect pieces: fn(caster: Node3D, target: Node3D). For a
## new power (a KotorPowerDef in the mod's rule_overrides folder) or the game's own (added after its script).
func on_power(power_id: int, fn: Callable) -> void:
	pass
## gives [who] ("player" or a companion's template) the prestige class [class_id] from their next level, as the story
## does for the game's own (a new class of the mod's works too); false if they already have one
func add_prestige_class(who: String, class_id: int, announce := true) -> bool:
	return false
## An achievement of the mod's own, on the Records page beside the game's: [goal] steps to earn it (1 for a moment);
## [hidden] says "???" until earned. Move it on with achievement_progress. Kept across games, by "<mod id>/<key>".
func add_achievement(key: String, achievement_name: String, text: String, goal := 1, hidden := false) -> void:
	pass
## A lore entry: the first time a conversation names [lore_name] (or one of [also_said]), a card says [text] under
## [kind] ("Person", "Place", "Event", "Group", "Thing"), and the journal keeps it in its Lore list.
func add_lore(lore_name: String, kind: String, text: String, also_said: Array = []) -> void:
	pass
## A card on the notification stack in the top right, beside the game's own (experience, items, journal): [title] in
## [color] over [text], with [icon] (a texture, or a picture file in the mod's folder) if given. Cards of one [kind]
## shown close together join into one, the newest words showing.
func notify(title: String, text := "", color := Color.WHITE, icon: Variant = null, kind := "") -> void:
	pass
## moves the mod's achievement [key] on by [by]; true when that earned it
func achievement_progress(key: String, by := 1) -> bool:
	return false
## [creature] fights with [ai] (a KotorAI of the mod's) instead of the game's; null gives it back to the game
func set_ai(creature: Node3D, ai: KotorAI) -> void:
	pass
## every creature made from the template [resref] fights with [ai]; null gives them back to the game
func set_template_ai(resref: String, ai: KotorAI) -> void:
	pass
func mod_path(relative: String) -> String:
	return ""
func write_log(text: String) -> void:
	pass
