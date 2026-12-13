# Modding guide

> [!WARNING]
> **This is early access.** Peragus, the Harbinger, the Ebon Hawk, Telos and Nar Shaddaa are rebuilt. Things
> are expected to be broken: missing features, bugs, rough edges. I can't fix, port or implement everything. The goal
> is an **engine recreation** of KOTOR 2: the original game's levels, scripts and rules running as they did, without
> modernizing its systems more than needed. Mod support follows the same idea: it gives you hooks into the original
> rules rather than a new game. The modding API is locked: what's there stays (see "The API's promise" below).

The full guide, with a page for every hook, recipes and step-by-step tutorials, is the **[modding section of the
website](https://daxmakingames.github.io/kotor2-remake/Modding-Wiki/)**. This file is the short version. Good places to start there: [Your first mod](https://daxmakingames.github.io/kotor2-remake/Your-First-Mod/), [Recipes](https://daxmakingames.github.io/kotor2-remake/Modding-Recipes/) and [Bring a KOTOR mod over](https://daxmakingames.github.io/kotor2-remake/Bring-a-KOTOR-Mod-Over/).

**Contents**
1. [What a mod can do](#what-a-mod-can-do)
2. [Installing a mod](#installing-a-mod)
3. [Making a mod, step by step](#making-a-mod-step-by-step)
4. [Packing and sharing](#packing-and-sharing)
5. [Texture overhauls](#texture-overhauls)
6. [Replacing models, sounds and conversations](#replacing-models-sounds-and-conversations)
7. [Changing part of a conversation](#changing-part-of-a-conversation)
8. [New feats, Force powers and classes](#new-feats-force-powers-and-classes)
9. [Companions of your own](#companions-of-your-own)
10. [HUD widgets and menu pages](#hud-widgets-and-menu-pages)
11. [Enemy behaviour](#enemy-behaviour)
12. [Achievements, combos, caches and the rest of 0.9.26's gameplay](#achievements-combos-caches-and-the-rest-of-0926s-gameplay)
13. [Mods that need other mods](#mods-that-need-other-mods)
14. [Checking a mod, and for players: conflicts and safe mode](#checking-a-mod-and-for-players-conflicts-and-safe-mode)
15. [Current limitations](#current-limitations)
16. [Rules for mod authors](#rules-for-mod-authors)
17. [Hook reference](#hook-reference)
18. [How the game is put together](#how-the-game-is-put-together)
19. [More examples: Starter Mod and five gameplay mods](#more-examples-starter-mod-and-five-gameplay-mods)
20. [Example: Hardcore](#example-hardcore)
21. [Status of mod support](#status-of-mod-support)

## What a mod can do

| Kind of mod | How | Example |
|---|---|---|
| Harder or easier play | Hooks on damage, accuracy, healing, XP, Force costs | Hardcore (below) |
| A game mode | New-game choices, events and the mod's own saved state | Hardcore's Ironman |
| New items and outfits | `add_item()`, beside the game's own items, with their own icons and textures | Prequel Robes (in progress) |
| Different story logic | Replace or wrap one of the original game's script functions | `script_function()` |
| Texture overhauls | A `textures` folder that replaces the game's textures by name | The HD packs Setup makes |
| New models | A `models` folder of `.glb` files that replace rooms, props, bodies, heads and weapons by name | A reshaped prop or weapon |
| New voices, sounds and music | A `sounds` folder: a voice line, effect or music track by its name | A recast voice, a new soundtrack |
| New or rewritten conversations | A `conversations` folder of `.dialogue` files, by the conversation's name | A rewritten talk, or a new one a script starts |
| A few lines of a conversation | A `conversation_patches` folder, or `patch_conversation()`: lines found by their original ids, several mods at once | Atton's Patter |
| New feats, Force powers and classes | Resources in `rule_overrides` (`KotorFeatDef`, `KotorPowerDef`, `KotorClassDef`), built from effect pieces with no code | Force Lash |
| Companions of your own | `add_companion` and `recruit_companion`: a full party member | Sela |
| HUD widgets and menu pages | `add_hud_widget` and `add_menu_tab` | Field Notes |
| Enemy behaviour | A `KotorAI` of the mod's (`set_ai`, `set_template_ai`) and the behaviour hooks | Self-Preserving Droids |
| Characters of your own | `add_character` and `spawn_character`: a name, a model of the mod's or the game's, a voice, a conversation | Starlight Club's singer |
| Scenes | `begin_scene`, `show`, `say`, `play_animation`, `walk_to`, `fade`, `end_scene` | A song and a dance on a stage |
| New levels and planets | A `levels` folder in the game's level format (`modding/tools/new_mod_level.py` starts one), `add_planet`, `link_door`, `travel` | Starlight Club |
| Classic expansions (new planets and areas) | Setup builds them in: their installer is run on its copy of the game, their levels built with the game's | A downloaded expansion |

Mods **add** and **hook**: they never edit the game's files. That's what lets several mods run together and be switched
off cleanly.

## Installing a mod

1. Put the mod's `.zip` (or its folder) in the **`mods` folder beside the game**. Don't unzip a `.zip` mod.

   | Platform | Where |
   |---|---|
   | Mac | `mods` beside `KOTOR2.app`, not inside it |
   | Windows, Linux (later) | `mods` beside the game's executable |
   | Any (also searched) | `user://mods`: on a Mac, `~/Library/Application Support/Godot/app_userdata/kotor2/mods` |
   | The project in the Godot editor | `mods/` in the project |

2. Open **Mods** on the title screen. Every mod found is listed with its version, description and any problems.
   **Open mods folder** there makes the folder if it isn't there yet.
3. Turn mods on or off with the switch beside each one, and set their load order (**Load earlier**, **Load later**, or
   **Find best order**, which sorts them by what each mod asks). Changes take effect at once, with no restart: what's
   already in a level (its models and textures) changes when a level next loads. A mod that says it needs a restart
   (`needs_restart`) gets a **Restart** button instead.
4. **Collections** save the mods you have on, and their order, under a name ("Hardcore playthrough", "HD overhaul").
   Pick one from the list at the top to switch to it.

A mod's settings are also under **Options → Mod settings**. New-game choices (such as Ironman) appear after
**New Game**. Every save records which mods made it, and loading a save made with different mods tells you so.

## Making a mod, step by step

**The quickest start** is to copy the Starter Mod (`modding/examples/starter`; Setup also puts it in the `mods` folder
beside the game): rename the folder and its `id` in
`mod.json`, turn it on in **Mods**, and edit its `main.gd`. Turning a mod off and on again reloads it, with no restart.
Or build one from nothing:

1. **Make a folder** named after your mod's id, in the project's `mods/` folder while you work on it:

   ```
   mods/my_mod/
     mod.json      what the mod is (required)
     main.gd       what it does: extends KotorMod (leave it out for an art-only mod)
     textures/     pictures, icons, data: anything else it needs (optional)
   ```

2. **Write `mod.json`** (below). The `id` must match the folder's name and never change after release.
3. **Write `main.gd`**: register hooks, settings and items in `_mod_ready()`.
4. **Run the game from the editor.** Your mod is listed on the Mods screen. Check the Output panel: every mod
   error starts with `Mod <id>:`.
5. **Test it** (`tools/mod_test.gd` shows how the examples are tested through the real game code).
6. **Pack it** (next section) and try the `.zip` in an exported game before you share it.

### mod.json: what the mod is

```json
{
  "id": "hardcore",
  "name": "Hardcore",
  "version": "1.0.0",
  "author": "you",
  "description": "Shown on the Mods screen.",
  "api": 1,
  "entry": "main.gd",
  "load_after": ["some_other_mod"],
  "conflicts": ["a_mod_that_breaks_with_this"],
  "replaces": ["res://data/tuning.tres"]
}
```

| Field | Meaning |
|---|---|
| `id` | The mod's name in code, saves and settings. Never change it after release |
| `api` | The hook version the mod was written for (`KotorMods.API_VERSION`, now 1). A mod for a newer game isn't loaded |
| `entry` | The script to run. `""` for a mod with no script |
| `load_after` | Mods this one must load after, so its hooks run after theirs |
| `conflicts` | Mods it can't run with. The second one found isn't loaded, and the Mods screen says why |
| `replaces` | Files its `.pck` or `.zip` replaces, so two mods replacing the same file are reported |
| `load_before` | Mods this one must load before. **Find best order** on the Mods screen sorts by both |
| `textures` | A folder of pictures that replace the game's textures **by name** (see Texture overhauls). Optional |
| `models`, `sounds`, `conversations` | Folders of files that replace the game's models, sounds and conversations **by name** (see Replacing models, sounds and conversations). Optional |
| `theme` | A Godot Theme (`.tres`) laid over the game's (`scenes/ui/kotor_ui.tres`): only what it sets changes. The menus' pieces are type variations named `Kit…` (KitCard, KitTile, KitPrimary, KitTab and so on), so a reskin can change one of them, a colour, or all of it. Optional |
| `level_settings` | A folder of `KotorLevelDef` resources (`.tres`), each taking the place of one level's settings: its name, light, fog, sky colour, ambient colour and exposure. Optional |
| `rule_overrides` | A folder of rule changes (`KotorFeatDef`, `KotorPowerDef`, `KotorClassDef`, `KotorCreatureDef`, `.tres`, any depth): each changes one feat, Force power, class or creature template, only in the fields it sets. Optional |
| `default_on` | `false` to start switched off when a player first finds the mod, so it changes nothing until they turn it on. Optional (on by default) |
| `needs_restart` | `true` if turning the mod on or off only works after a restart (it changes something it can't undo when taken out). Optional |
| `icon` | A square picture shown beside the mod's name (PNG, JPG or WebP; 256 × 256 is plenty). Optional |
| `pictures` | Screenshots for the mod's page, which players scroll through: `["pictures/1.png", "pictures/2.png"]`. Optional |
| `requires` | Mods this one needs, with a lowest version if it matters: `["power_cells", "starlight_club >= 1.2"]`. Turning this one on turns them on; it loads after them; it won't load without them. Optional |
| `conversation_patches` | A folder of changes to single lines of the game's conversations (see Changing part of a conversation). Optional |
| `links` | Web pages shown as buttons on the mod's page: `{"Nexus page": "https://..."}`. Optional |
| `changelog` | What changed in each version, shown as What's new: a file in the mod (`"CHANGELOG.md"`) or `{"1.1.0": "..."}`. Optional |
| `tags` | Words for the Mods screen's filter, beside the kinds it works out itself: `["combat", "loot"]`. Optional |

### main.gd: what the mod does

```gdscript
extends KotorMod

func _mod_ready() -> void:
	add_option(&"enemy_damage", "Enemy damage", TYPE_FLOAT, 1.5, 1.0, 3.0, 0.25)
	add_new_game_choice(&"ironman", "Ironman", ["Off", "On"], 0, "One life.")
	hook(&"damage_dealt", _harder_hits)
	on(&"player_down", func(): if choice(&"ironman") == "On": Kotor.all_is_lost())

func _harder_hits(damage: int, ctx: Dictionary) -> int:
	var victim = ctx["victim"]
	if victim is Node and victim.is_in_group(&"player"):
		return roundi(damage * float(setting(&"enemy_damage")))
	return damage
```

What a mod has (`scripts/mods/kotor_mod.gd`):

| Call | What it does |
|---|---|
| `_mod_ready()` | Override it. Runs once every mod is loaded, in load order |
| `hook(name, fn)` | Change a number or decision: `fn(value, ctx: Dictionary) -> value`. Returning `null` keeps the value |
| `on(name, fn)` | Hear that something happened: `fn(...)` with the event's arguments |
| `script_function(name, fn)` | Replace or add an NWScript function: `fn(args: Array, vm, original: Callable) -> Variant`. Call `original.call(args, vm)` to keep the game's own result |
| `add_option(key, label, kind, default, low, high, step)` | A setting on the Mods screen and in Options, kept between games. `kind` is `TYPE_BOOL`, `TYPE_INT` or `TYPE_FLOAT` |
| `setting(key)` | That setting's value now |
| `add_new_game_choice(key, label, choices, default_index, text)` | A choice made once for a new game, kept with its saves |
| `choice(key)` | That game's choice |
| `save_data()` | A Dictionary that's saved and loaded with the game. Keep the mod's state here |
| `save_version(n)` | The version of what `save_data()` holds (1 until set). Raise it when its shape changes |
| `upgrade_save(from, fn)` | How to bring saved data from version `from` to the next: `fn(data)` changes it in place. A save several versions behind goes through each step as it loads |
| `add_item(resref, data)` | A new item beside the game's own, never replacing one. Outfits name a body and their own textures (see the wiki's Adding items and Outfits) |
| `add_item(load(mod_path("items/x.tres")))` | The same, from an item made in Godot's Inspector: **New Resource → KotorItemDef**, saved in the mod's folder |
| `add_items_in(folder)` | Every `KotorItemDef` (`.tres`) in a folder of the mod |
| A `KotorWeaponDef` or `KotorArmorDef` | A weapon (model, how it's held, damage) or armour (how it looks worn, defence) on one Inspector page; added the same way |
| **Replaces Game Item** on, with a game item's resref | Changes that item of the game's everywhere, instead of adding a new one; a later mod wins |
| `give_item(resref, count)` | Puts an item in the party's inventory |
| `change_level(load(mod_path("levels_settings/301nar.tres")))` | A level's settings in place of the game's: a `KotorLevelDef` made in the Inspector (**New Resource → KotorLevelDef**), with its Module set |
| `replace_rule(load(mod_path("rules/tough_vrook.tres")))` | Change one feat, Force power, class or creature template: a `KotorFeatDef`, `KotorPowerDef`, `KotorClassDef` or `KotorCreatureDef` made in the Inspector, with its id (the feat's or power's number, the class's number, the template's name) and only the fields to change. Fields left as a new resource has them keep the game's value; `replace_all` makes it a whole new entry |
| `start_conversation(conv, owner)` | Starts a conversation: one of the mod's own (its `conversations` folder) or the game's |
| `give_conversation(tag, conv)` | Gives whoever has that tag in the level a conversation: talking to them starts it. Call it from `on(&"level_loaded", ...)` |
| `add_conversation_action(name, fn)` | Something the mod's conversations can do: a line with `$> Kotor.act("name", ...)` runs `fn(params: Array, owner)` |
| `add_conversation_check(name, fn)` | A condition its conversations can test: `[if Kotor.cond("name", ...) /]` asks `fn(params: Array) -> bool` |
| `add_quest(tag, name, entries, planet)` | A quest of the mod's own in the journal: `entries` is `{state: text}` |
| `set_quest(tag, state)` | Moves a quest on, as the game's scripts do (the journal shows its new entry) |
| `add_store(tag, name, items, markup, markdown)` | A store of the mod's own: items as resrefs, or `{"resref", "infinite"}` for stock that never runs out |
| `open_store(tag)` | Opens it (or one of the level's stores, by its tag) |
| `mod_path(file)` | The path of a file of the mod's, for `load()` |
| `write_log(text)` | A line in the game's log, marked with the mod's id |
| `id`, `info`, `folder` | The mod's id, its whole `mod.json`, and where its files are |

A mod also has the public parts of `Kotor`: names without a leading underscore, such as `Kotor.notice`,
`Kotor.party`, `Kotor.stats`, `Kotor.add_item` and `Kotor.all_is_lost()`. Underscored names are internal and change
without warning.

**A creature's state** (health, down, dead, in a fight, faction) is its `KotorVitals`. Read it with `KotorCombat`'s
helpers (`hit_points`, `max_hit_points`, `is_dead`, `is_down`, `is_engaged`, `fight_target`, `faction_of`). Change
it with `KotorCombat.set_hit_points(who, hp)` and the like. To hear changes, connect to its signals:
`KotorVitals.of(who).health_changed`, `down_changed`, `died`, `fight_changed` and `faction_changed`.
`KotorVitals.fighting` lists everyone in a fight right now. The player's own health is `Kotor.player_hp`.

**Kinds of creature** are scenes in `scenes/npc/`: `KotorDroid` (`droid.tscn`, and `mining_droid.tscn` built on it)
and `KotorHumanoid` (`humanoid.tscn`). Each has its own settings in the Inspector: `sight_range`, `ability_chance`,
`idle_chatter`, `never_throws` and `throws_grenades`, plus `plant_feet` for humanoids. To change a kind, use `npc_spawned`. To give
creatures a scene of the mod's own, use `npc_scene`.

A folder mod's `main.gd` is read as source, so it can't `preload` files beside it or use `class_name`. Load its other
files with `load(mod_path("..."))` or put them in a `mod.pck`. A `.zip` mod's files are ordinary `res://mods/<id>/` paths.

## Packing and sharing

Players get one `.zip`, which they drop into their `mods` folder. Inside it, everything is under `mods/<id>/`, which is
where the game mounts it (`res://mods/<id>/...`), and only while the mod is on.

| Your mod has | Pack it with | Why |
|---|---|---|
| Only scripts and JSON | `modding/tools/pack_mod.sh <mod folder>` | A plain zip is enough: the game reads `main.gd` and JSON as they are |
| Pictures, icons or textures | `python3 tools/pack_art_mod.py <mod folder>` | Pictures must go through Godot's import, or an exported game can't load them |

Both write `<id>.zip` to `dist/` beside the mod folder (or to a folder you give as the second argument).

**`pack_art_mod.py`** needs Godot 4.7 (the editor; pass `--godot <path>` if it isn't in `/Applications`). It:

1. Makes a small Godot project around your mod (`installer/mod_project`): every texture with mipmaps and VRAM
   compression, like the game's own.
2. Imports it and exports it as a `.zip`.
3. Keeps only your mod's files and their imports, so it can't replace the game's own project files.

It's what Setup does for the HD texture mods. Loading your pictures with `Kotor.mods.texture(mod_path("textures/x.png"))`, or
naming them in `add_item`, works from a packed zip and from a folder.

**By hand:** put your mod folder in a folder called `mods`, and zip that `mods` folder. This only works for mods
without pictures.

**Before you share it:**
- [ ] `version` in `mod.json` raised since the last release
- [ ] It loads from the `.zip` in an exported game, not only from the editor
- [ ] Switched off, the game is back to normal
- [ ] Tell players which other mods it needs or conflicts with (`load_after`, `conflicts`)
- [ ] Credit the authors of anything you used, and have their permission to share it
- [ ] No files from the original game in your zip

## Texture overhauls

A texture overhaul is a mod with a `textures` folder and no script:

```json
{ "id": "my_hd_pack", "name": "My HD pack", "version": "1.0.0", "api": 1, "entry": "", "textures": "textures" }
```

Every picture in `textures/` replaces the game's texture with the same name (lower case, no extension), wherever it's
used: rooms, lightmaps, props, characters, weapons. `plc_desk1.png` replaces `plc_desk1`. If two mods replace the same
texture, the one later in the load order wins (use `load_after`). Turn the mod off and the standard textures come back.

- Pack it with `modding/tools/pack_art_mod.py`, so the pictures are mipmapped and VRAM-compressed. A folder mod works too,
  but its pictures are read uncompressed every time the game starts: slow, and heavy on memory for HD textures.
- Pictures are used as they look in an image viewer. Two props show theirs flipped, `plc_desk1` and `plc_comppnl_b`,
  so a replacement for those must be flipped the same way.
- **Textures made for the original game** (`.tga`, and its own kind of `.dds`): `python3 modding/tools/kotor_texture_to_png.py
  <files or folder> --out <mod>/textures` makes `.png` files the right way up, those two flipped. More in the website's
  [Bring a KOTOR mod over](https://daxmakingames.github.io/kotor2-remake/Bring-a-KOTOR-Mod-Over/).
- A texture's TXI settings (transparency, animation) come from the game's original.

**Vanilla Planets HD and Vanilla Characters HD** are made into two such mods on the player's computer, from their own
downloads (`step43_hd_mods.py`, then `install.py` packs them into `planets_hd.zip` and `characters_hd.zip`). Only
textures the game uses go in, and none that the Peragus fix mods supply. The base game keeps the standard textures.
On the development machine the packs are still built into the project (`hd_in_base` in `pipeline_paths.py`).

## Translations

The remake's own words (menus, messages, cards, the workbench and stores, Options) can be translated; the original
game's conversations, names and journal stay as the game has them.

1. Take `translations/kotor_ui.pot` from the game's files (or make it fresh with `python3 tools/translation_template.py`).
2. Copy it to `translations/<language code>.po` in your mod's folder: `fr.po`, `de.po`, `pt_BR.po`.
3. Fill in each `msgstr`. Words with `%d` or `%s` keep them in the same order: they become numbers and names.

Any .po editor works (Poedit, or a text editor). The game reads the file as it is: no importing. Players pick it in
Options → Accessibility → Language, which lists every language a mod or the game has words for, each named in its own
language, or Automatic for the system's. A line left empty stays in English.

## Lore entries

`add_lore(name, kind, text, also_said)` adds an entry: the first time a conversation names it (or any of `also_said`),
a small card says `text` under `kind` ("Person", "Place", "Event", "Group", "Thing") and the journal keeps it under
Lore. The game's own entries are in `data/lore.json`. The `lore_found` hook tells you when one is found.

## Replacing models, sounds and conversations

These work like textures: a folder named in `mod.json`, and each file replaces the game's one with the same name (lower
case, no extension). Later mods in the load order win, and turning the mod off brings the game's own back.

```json
{ "id": "my_swaps", "name": "My swaps", "version": "1.0.0", "api": 1, "entry": "",
  "models": "models", "sounds": "sounds", "conversations": "conversations" }
```

- **Models** (`.glb` or `.gltf`; a packed mod can also use `.tscn`/`.scn`): rooms, props, bodies, heads and weapons, by
  the game's model name (`plc_footlker.glb`, `dor_per01.glb`, `p_atton_body`'s body model, `w_blstrpstl_001.glb`).
  Meshes named as in the original get the game's own textures and lightmaps; any other mesh is drawn with its own
  material. A level's layout and walkable floor stay the game's: a room model changes how the room looks, not where you
  can walk. Characters keep the original skeleton's bone names, or animations won't fit.
- **Sounds** (`.ogg`, `.wav` or `.mp3`): voice lines by their resref (`101101atton001`), sound effects by theirs, music
  tracks by theirs. Each is read when it plays.
- **Conversations** (`.dialogue`): by the conversation's name (`101atton`), in Dialogue Manager's format. A
  conversation with a **new** name is the mod's own: give it to a character with `give_conversation`, or start it with
  `start_conversation`. Its lines can run the mod's own actions and checks (`add_conversation_action`,
  `add_conversation_check`) through `Kotor.act("name", ...)` and `Kotor.cond("name", ...)`, as the game's own
  conversations run its scripts. A line can also call `Kotor.on_line(...)` for a voice and camera, as the game's do;
  without one, the line is shown with the conversation's own camera. The Cantina Errand example is a whole one.
- A folder mod's models and conversations are read as the game runs; a packed mod's (`modding/tools/pack_art_mod.py`) are
  imported, which loads faster.

## Characters, scenes, levels and planets

The full guides are on the website: [Characters and scenes](https://daxmakingames.github.io/kotor2-remake/Characters-and-Scenes/), and [New levels and planets](https://daxmakingames.github.io/kotor2-remake/New-Levels-and-Planets/). In short:

```gdscript
extends KotorMod

func _mod_ready() -> void:
    add_character("singer", {"name": "Vex Tallon", "appearance": 47, "conversation": "mod_singer", "tag": "VEX_TALLON"})
    add_planet("club", {"name": "Starlight Club", "icon": "planet.png", "at": [640, 430], "module": "stclub01"})
    on(&"level_loaded", func(module):
        if module == "stclub01":
            spawn_character("singer", "STCLUB01_STAGE"))

func dance(vex: Node3D) -> void:          # a scene: await it through
    begin_scene()
    show(vex)
    await say(vex, "This one's for you.", "vex_01")     # vex_01.ogg in the mod's sounds folder
    show(vex, 5.5, true)
    play_animation(vex, "dance", 6.0)
    await wait(6.0)
    end_scene()
```

- **A character** starts from one of the game's appearances (its skeleton, animations and walk). Give it a `body` and
  `head` of the mod's (`models` folder, by file name) to have a model of its own; keep the skeleton's bone names.
- **A level** of the mod's is a folder in `levels`, in the game's level format: `python3 modding/tools/new_mod_level.py <mod
  folder> <level>` writes one you can walk around in, to build yours from. It's read straight from the mod.
- **Getting there**: a planet on the galaxy map (`add_planet`), a door of a game level sent there (`link_door`), or
  `travel(level, waypoint)` from anywhere.
- **Classic expansions** that add planets aren't remake mods: players download them and Setup builds them in (its Mods
  page lists them). See "Classic KOTOR 2 mods" below.

`modding/examples/starlight_club` has all of it: a club on its own planet, and a singer who dances when you ask.

## Changing part of a conversation

Replacing a whole conversation (`conversations`) means two mods can't both touch it. A **patch** changes single lines,
found by their ids from the original game, and every mod's patches are laid on in load order. The ids are in the
game's `import/kotor/dialogue/<conv>.dialogue`, after `~ `: `e3` is the original's entry 3 (someone speaking), `r12`
its reply 12 (an answer you can pick). A `conversation_patches` folder holds one file per conversation, named after
it (`101atton.json`):

```json
[
  {"op": "add_reply", "in": "e5", "text": "Know any good jokes?", "to": "attons_patter_e1", "check": "attons_patter_not_asked"},
  {"op": "add_nodes", "file": "joke.dialogue"}
]
```

| Change | What it does |
|---|---|
| `set_text` `node`, `text` | New words for an entry, said by the same speaker |
| `hide_reply` `reply` (`in`) | Takes away the answers that lead to a reply: everywhere, or only in one entry |
| `add_reply` `in`, `text`, `to` (`check`, `at`) | A new answer, going to a line of the game's or one you added; offered only when `check` passes (`!check` for not) |
| `add_check` `reply`, `check` (`in`) | The answers leading to a reply are offered only when `check` passes too |
| `add_action` `node`, `action` | Runs an action (yours, `add_conversation_action`, or a game script) when the entry is reached |
| `go_to` `node`, `to` | An entry with no answers goes on somewhere else |
| `add_nodes` `text` or `file` | New lines in the conversation's own format; start their names with your mod's id |

`patch_conversation(conv, fn)` in `main.gd` does the same in code: `fn` gets a `KotorConversationPatch` with a method
for each change. A change that can't find its line is skipped and logged, and the mod checker reports it before you
share the mod. `modding/examples/attons_patter` is a working one.

## New feats, Force powers and classes

The Resources that change the game's rules (`rule_overrides`, `data/rules/README.md`) also make new ones: set `id`
to a number the game doesn't use (9000 and up). Give them an `icon` by texture name and put the picture in the mod's
`textures` folder.

- **A power** (`KotorPowerDef`): its `effects` are a list of `KotorEffectPiece`s, done in order when it's cast: damage
  (with dice, a per-level part, a save that stops or halves it, a damage type), healing, Force healing, stun,
  paralysis, knockdown, slow, speed, poison, regeneration, a shield, or a bonus to attack, defense, damage or saves for
  some seconds, on the target, the caster, enemies near the target, allies near the caster, or the party. `levels`
  says which classes can pick it at which level. For anything else, `on_power(id, fn)` in `main.gd`.
- **A feat** (`KotorFeatDef`): `bonuses` while a character has it: `{"attack": 1, "defense": 2, "saves": 1,
  "awareness": 2, "force_cost": -10}` (a skill by name; force_cost in percent). `classes` says who can pick it or is
  given it, as feat.2da: `{"jgd": [0, -1, 0]}` is "Guardians can pick it".
- **A class** (`KotorClassDef`): `like` a class of the game's (3 Guardian, 4 Consular, 5 Sentinel...) gives it that
  class's feats, powers, class skills and any number you didn't set; it needs its own `feat_column` and `power_column`.
  `starting` offers it at character creation, with `short`, `color`, `abilities` and `icon`.
  `add_prestige_class(who, id)` gives one as a prestige class, as the story does.

`modding/examples/force_lash` has one of each, with no code for what they do.

## Companions of your own

```gdscript
func _mod_ready() -> void:
	add_companion("sela", {"name": "Sela", "appearance": 137, "class": 3, "level": 3,
			"abilities": [14, 16, 12, 10, 12, 12], "gear": {"armor": "a_light_x02"},
			"portrait": "po_sela", "influence": 55, "barks": "p_mira", "conversation": "sela_talk"})
	on(&"game_started", func(_new: bool) -> void: recruit_companion("sela", false))
```

A companion is a full party member: picked at party select, with influence (from 50, or where you start it), a sheet
that levels and equips, Force powers, battle cries (another companion's set, or `{"battle": ["sela_cry1"], ...}` from
your sounds), their own conversation (its opening's conditions mark it new on the HUD), and their place in the save.
`recruit_companion(key, true)` brings them along at once if there's room. Their party slot (from 100 up) is the same
every time, for `influence_change` and scripts. `modding/examples/sela_companion`.

## HUD widgets and menu pages

`add_hud_widget(key, scene, corner)` puts a Control of the mod's on the HUD: `"top_left"`, `"top_center"`,
`"top_right"`, `"bottom_left"` or `"bottom_right"`. It hides with the HUD in conversations and scenes, and is made
again with each level's HUD. `add_menu_tab(title, scene)` adds a page to the game menu, its tab after Map, with Q and E
(or the bumpers) turning to it like the others; a Control with `page_opened()` hears each opening. `scene` is a
PackedScene, a scene's path in the mod, or a function returning a Control. `modding/examples/field_notes`.

A mod's page, or any screen a mod shows, works with a controller, the keys and the mouse like the game's own
(`KotorNav`): something is selected when it opens (and again where it was when it opens next), the selection
highlight follows the focus, pointing moves it, the right stick scrolls, LT and RT step a row of
`KotorUiKit.segment()` filters, and the prompt bar names A and B. Give buttons `focus_mode = FOCUS_ALL` to be part of
it. To name a screen's own buttons in the bar and have them work on every device, call
`KotorNav.actions(root, {action: [label, callable]})` on the screen's top Control, with the menus' shared actions:
`ui_secondary` (X or F), `ui_details` (Y or R), `subtab_prev`/`subtab_next` (LT/RT or Z/C), `page_prev`/`page_next`
(LB/RB or Q/E), or `ui_accept`/`ui_cancel` with only a label to rename Select and Back:

```gdscript
KotorNav.actions(self, {&"ui_secondary": ["Sell all", _sell_all], &"ui_details": ["Sort", _sort], &"ui_cancel": ["Leave"]})
```

`notify(title, text, color, icon, kind)` puts a card on the notification stack in the top right, beside the game's own
(experience, influence, items given, journal updates, achievements): `notify("Bounty paid", "+500 credits",
Color.GOLD, "icons/bounty.png")`. Cards of the same `kind` shown close together join into one, the newest words
showing. Like the game's, they wait out menus and conversations.

## Enemy behaviour

A `KotorAI` is a mod's own way to fight: override `pick_target`, `think` (queue an action with `attack`, `move_to`,
`flee`, `cast`, `wait` and return true) or `pick_power`; anything not overridden stays the game's. Give it to one
creature with `set_ai(creature, ai)`, or to every one made from a template with `set_template_ai(resref, ai)`. Without
a class of your own, the hooks `enemy_target`, `target_score`, `enemy_action` and `enemy_power` change the game's
choices, and `companion_target`, `companion_action` and `companion_power` the party's. `modding/examples/self_preserving_droids`.

## Achievements, combos, caches and the rest of 0.9.26's gameplay

The game's own new systems are hookable like the rest: `add_achievement(key, name, text, goal, hidden)` and
`achievement_progress(key, by)` put a mod's achievements on the Records page beside the game's; `combo` and
`combo_damage` for party combos; `cache_found` and `cache_loot` for hidden caches; `use_minigame` to turn the lock and terminal minigames on or off for a check; `power_cast`,
`bestiary_updated` and `achievement_earned` to hear what happened. Difficulty, random loot and levelling speed are the
game's own modifiers on `attack_bonus`, `regen_rate`, `enemy_think`, `target_score`, `xp_award` and `container_loot`,
first in each chain, so a mod's hook sees their numbers.

## Mastery, named gear, bounties and positioning

Weapon and form mastery (`KotorMastery`) earns points from the game's own events; `mastery_points` changes what an
action earns and `mastery_rank` is heard on a rank up. Named gear (`KotorUniques.LIST`) takes new entries at your mod's
start, each a game item with properties added; `unique_drop_chance` changes the odds and `unique_found` is heard. The
bounty boards (`KotorBounties.GANGS` per planet) take new kinds of target; `bounty_reward`, `bounty_taken` and
`bounty_done` for contracts, and `ambush_chance` and `ambush` for bounty hunters. Flanking, cover and takedowns come
through `position_edge` for every attack.

## Modern combat: dodge, block, parry, glancing hits, class signatures, orders

With Options → Combat style Modern (the default), the character being played can dodge and block (`KotorGuard`), a
block started just before a blow parries it, and a roll that misses by a little glances for part of the damage.
`guard_answer` can change how a blow is answered. Each class has a signature (`KotorClassIdentity.SIGNATURES`, chosen
by `class_signature`); its numbers are read where they apply (`value(who, what, otherwise)`). Holding the tactical
pause key opens the order wheel (`KotorOrderWheel.order(what, members)` gives one from code); `order_given` is heard.

## Exploring, choices and New Game Plus

Each area keeps count of what there is to find (`KotorAreas`): containers with something in them, hidden caches and
Force Echoes, shown on the Map page; the first visit gives a little experience (`area_discovered`), finding everything
pays once (`area_reward`, `area_cleared`). The Journal's CHOICES list (`KotorChronicle`) keeps replies that moved
alignment or influence; `KotorChronicle.note(speaker, said, marks)` adds your own, `chronicle_noted` is heard. New Game
Plus (`KotorNewGamePlus`) starts from a save of level 8 or more; `ng_plus_carry` changes what's carried and
`ng_plus_scale` how much tougher enemies get. `Kotor.ng_plus` says which time round it is.

## Stores, factions, lessons and side jobs

Stores (`KotorStores`) keep a buyback list, restock what's used up after a while (`store_restock`) and take one haggle
per restock (`haggle_roll`). Faction standing (`KotorFactions`) runs from -100 to 100 and moves store prices, bounty
pay and how often hunters come; `KotorFactions.add_faction(id, name, planets, tags)` adds one, `faction_points` changes
a gain or loss and `faction_changed` is heard when a rank changes. Kreia's lessons (`KotorLessons.LESSONS`, each a
`KotorForms.bonus` kind) take new entries at your mod's start; `lesson_mark` and `lesson_learned`. Smuggling runs
(`KotorSmuggling.GOODS`) have `smuggling_pay`, `smuggling_search` and `smuggling_done`; random encounters
(`KotorRoadside.EVENTS`, each choice a dictionary of effects: light, dark, faction, credits, medpac, fight, persuade,
lesson, xp) have `roadside_chance` and `roadside_event`; the Ebon Hawk's combat simulator (`KotorSim.CHALLENGES`) has
`sim_score` and `sim_done`. A conversation reply that leads to a skill or ability check shows the number it needs
(`KotorReplyCheck`), asking `dialogue_check` when a mod changes checks.

Enemies fighting together fight as a squad (`KotorSquads`): shooters back off and, at the clever setting, take cover
behind props; melee fighters go round to flank; the toughest of three or more leads and rallies them; the badly hurt
fall back once. `squad_role` changes or turns off an enemy's role ("" fights the old way) and `squad_order` is heard for
each move. A prop between 0.5 and 1.5 m tall gives cover (a box on physics layer 21, `KotorPositioning.COVER_LAYER`).

With Force physics on (Options → Gameplay), Push, Wave, Whirlwind and Throw throw people (`KotorForcePhysics`): further,
in an arc, slammed against walls, dropped off ledges, knocking down others of their side in the way; a humanoid killed
by a shove goes limp (`KotorRagdoll`), and small props nobody uses get knocked about. `force_throw` changes the distance
and `force_slam` is heard for each slam. Flung props are on physics layer 23 and limp bodies on 24.

Force Echoes (`KotorEchoes`) shimmer in each area once the player has a Force power; meditating at one plays a ghostly
scene and spends it. `echo_kind` picks what it shows (struggle, hiding or voice) and `force_echo` is heard after.

## Tools for making mods

- **The mod starter project** (`modding/starter_project` in the releases repository, built by `tools/make_mod_kit.py`):
  a Godot 4.7 project with code completion for the game's API (`stubs/`, empty bodies, never part of a mod) and the
  KOTOR Mod Kit dock: New mod, Check, Package .zip and Run in game. Run in game starts the installed game with
  `-- --mods-from=<project>/mods`: every mod there is on, loaded from that folder, and reloaded when you save one of its
  files. Guide: [the starter project](https://daxmakingames.github.io/kotor2-remake/Mod-Starter-Project/).
- **In the game, Mods → Make and share:** the hook playground (watch any hook, run a snippet on it), the conversation
  patcher (change lines and answers, saved as a conversation patch in a mod of your own), share codes (`K2R1-…`: the
  mods on, their settings and the play options) and **Reload mods when their files change**. A folder mod's page has
  **Reload**.
- **Errors by mod:** an error whose file or backtrace is in a mod's folder is counted against that mod
  (`KotorModErrors`): the player is told once, the mod's page lists them, bug reports name them, `mod_error` is heard,
  and after a crash safe mode names the mod whose scripts were running.
- In this project's KOTOR dock, **Play with hot reload** runs the game with `res://mods/` the same way.

## Mods that need other mods

`"requires": ["power_cells >= 1.0"]` in mod.json: turning the mod on turns on what it needs, turning that off turns
off what needs it, it loads after them, and without them it doesn't load and the Mods screen says why ("needs Power
Cells 1.0 or later (0.9 is installed)"). `modding/examples/scavenger` needs Power Cells.

## Checking a mod, and for players: conflicts and safe mode

**The KOTOR dock** (in the editor): **New mod…** writes a mod.json, a `main.gd` with a working example of each kind you
pick, and the folders they read; **Check mod** looks it over (mod.json fields and typos, the files it names, hook
names and kinds in `main.gd`, conversation patches against the game's conversations, rule Resources); **Pack mod**
checks it and makes the `.zip` in `build/mods/`. The same checker runs on the Mods screen, so players see a broken
mod's problems in plain words.

**For players:**
- **File conflicts** on the Mods screen lists every texture, model, sound and conversation two mods that are on both
  replace, and who wins now (the later in load order). Pick another mod for a file and that pick stays, and is saved
  with a collection.
- **Mod pages** show the mod's kinds and tags (and the filter can show one kind), its links, what it needs, and What's
  new from its changelog.
- **Safe mode**: if the game closed unexpectedly with mods on, the next start keeps them off and says which mod was
  loading; **Load my mods** or **Keep them off** (the Mods screen can load them later).

## Current limitations

What a mod **can't** do yet. Most of these are planned; some may never be, since the aim is to recreate the
original engine, not to rebuild it.

| Limitation | What to do instead |
|---|---|
| **Only part of the game exists**: Peragus, the Harbinger, the Ebon Hawk, Telos and Nar Shaddaa | Mods that hook rules and items work everywhere the game goes later. New places come as a mod's own levels or a classic expansion |
| **A game level's layout can't be changed**: its rooms and floor are the game's | Add a level of your own (`levels` folder) and send a door to it with `link_door` |
| **A replaced model can't move walls or floors**: the walkable layout comes from the game's walkmesh | Change how a room looks, not its shape underfoot |
| **Hooks exist for 80 decisions and events** (the tables below): combat details, skill checks, how enemies and companions fight, loot, stores, influence, alignment, forms and minigames among them | Ask for a hook: each one is a small change in the game |
| **A folder mod's `main.gd` is read as source**: no `class_name`, no `preload` of files beside it | `load(mod_path("..."))`, or pack it into a `.zip` |
| **Windows, Linux and the Steam Deck are experimental**: mods work there as on a Mac, but are tested less | Tell me what breaks |
| **A classic KOTOR 2 mod brings only its pictures and models** (see below) | Its scripts, conversations and tables would need porting: hooks, items and the mod's own conversations do most of it |

## Classic KOTOR 2 mods

Years of KOTOR 2 mods were made for the original's Override folder. Put a classic mod's folder (as you downloaded it,
unpacked) in **`KOTOR2 Classic Mods`** in your Downloads folder, and Setup's next build lays what the remake can use
over the game it builds from:

- **Used:** textures (`.tga`, `.tpc`, `.dds`, with their `.txi`) and models (`.mdl`, `.mdx`), by name, as the original
  would. A texture or model mod usually just works.
- **Not used:** scripts, conversations, templates and tables (`.ncs`, `.dlg`, `.utc`, `.2da` and the like), and
  TSLPatcher installers (`tslpatchdata`). The remake runs the game's own story with TSLRCM's fixes; a mod's version of
  one of those was never tested with it. To bring one over, rebuild it as a mod of this game: the website's
  [Bring a KOTOR mod over](https://daxmakingames.github.io/kotor2-remake/Bring-a-KOTOR-Mod-Over/) shows how.

What was used and what wasn't, for each one, is in the build's `classic_mods.json`.

**Expansions are the exception.** A classic mod that adds planets or areas (new levels, shipped as `.mod` files) is
built in whole: Setup finds it in the Downloads folder (or dropped on its window), lists it on the Mods page under
"Expansions: new planets and areas", and its build runs the mod's own TSLPatcher installer on the pipeline's copy of
the game (`step05b_expansions.py`), never the game itself. Its tables, text, scripts and conversations are patched over
TSLRCM's, and its new levels are built with the game's. Adding or removing one builds the game data again.

## The API's promise

The modding API is **locked for 1.0**, at version 1. New hooks, new context keys, new `KotorMod` methods and new
parameters with defaults can still be added, but nothing a mod relies on is removed, renamed or changed:

- every hook keeps its name and kind;
- an event keeps its arguments, so your listener still fits;
- a modifier keeps its value's type and every key it gives in `ctx`;
- every `KotorMod` method keeps its name and parameters;
- `mod.json`'s fields and the four kinds of replacement (textures, models, sounds, conversations) stay.

The game holds itself to this: `modding_wiki/data/api_lock.json` records the API as it was locked, and the build checks
the game against it before every release (`modding_wiki/api_lock.py`). A change that would break a mod stops the
release. If one ever has to happen, `KotorMods.API_VERSION` goes up and a mod made for version 1 keeps loading.

## Rules for mod authors

- Don't edit `import/` or `data/` in place: replace files from a `.zip` or `.pck`, or change values through hooks.
- Keep state in `save_data()`, never in globals the original scripts use. Those belong to the story.
- Never bulk-load audio. Load a sound when it's needed: importing many audio files at once has crashed the project.
- Expect other mods in the same chain: change the value you're given.
- Give the mod a version in `mod.json` and raise it when its save data changes, since saves record it.

## Hook reference

The list is `KotorMods.HOOKS`, so asking for a hook that doesn't exist, or using `on()` with a modifier, is refused
with an error that says why. Each hook has a page on the website ([the hook reference](https://daxmakingames.github.io/kotor2-remake/Hook-Reference/)) with its types, what's in `ctx`,
and an example. The tables below are written from the same descriptions, so they match the game.

- **Modifiers** run as a chain: every mod that hooked one gets the value in load order and returns it, changed or not.
  Change the value you're given rather than computing one from scratch, so other mods' changes survive.
- **Events** tell every listening mod that something happened.

<!-- hooks: start (written by modding_wiki/build_hooks.py) -->

### Game flow

| Hook | Kind | Value or arguments | What it's for |
|---|---|---|---|
| `game_started` | event | `new_game: bool` | A game has begun: a new one, once character creation finishes, or a saved one, once it has finished loading. |
| `level_loaded` | event | `module: String` | A level has finished loading and the player is in it. |
| `level_leaving` | event | `module: String, to: String` | The player is about to leave a level for another one. |
| `heartbeat` | event | `seconds: float` | Every six-second round of play, the original game's own heartbeat. Not during conversations. |
| `paused` | event | `open: bool` | The pause menu has opened or closed. |
| `run_finished` | event | (none) | The end of what's playable: the demo's end screen, as the story leaves for the Ebon Hawk. |
| `can_load` | modifier | `bool` | Whether the player may load a save mid-game: the pause menu's Load button, and the game-over screen's Load Checkpoint. |
| `mod_error` | event | `mod_id: String, text: String` | A mod's own scripts had their first error this session. |
| `ng_plus_carry` | modifier | `Dictionary`, ctx `{from}` | What a New Game Plus carries over from the save it starts from. |
| `ng_plus_scale` | modifier | `int`, ctx `{cycle}` | Levels enemies gain in New Game Plus. |

### Combat and survival

| Hook | Kind | Value or arguments | What it's for |
|---|---|---|---|
| `attack_bonus` | modifier | `int`, ctx `{attacker, target}` | The attack bonus for one attack roll, the d20 roll plus this against the target's defense. |
| `defense` | modifier | `int`, ctx `{victim}` | Someone's defense, what an attack roll must reach to hit them. |
| `damage_dealt` | modifier | `int`, ctx `{attacker, victim, type}` | Damage about to be taken, after resistances. Every kind passes here: blows, shots, grenades, Force powers and scripts. |
| `can_attack` | modifier | `bool`, ctx `{attacker, target, weapon}` | Whether an attack happens at all, asked before the roll. Return false to hold it back. |
| `attack_made` | event | `attacker: Node3D, target: Node3D, hits: bool` | An attack roll has been made against a creature, and whether it hit. |
| `deflect_chance` | modifier | `float`, ctx `{victim, attacker}` | The chance that a ranged hit is turned aside by its target. |
| `deflected` | event | `victim: Node3D, attacker: Node3D, damage: int` | A bolt was turned aside, with the damage it would have done. |
| `damaged` | event | `attacker: Node3D, victim: Node3D, amount: int` | Someone has taken damage. |
| `died` | event | `who: Node3D, killer: Node3D` | A creature has died (not a party member going down). |
| `player_down` | event | (none) | The player has fallen. Unless a mod steps in, a companion can come and revive them. |
| `regen_rate` | modifier | `float`, ctx `{who}` | How fast health comes back out of combat, in points per second. |
| `shield_rate` | modifier | `float` | How fast the player's shield recharges, in points per second. |
| `heal_amount` | modifier | `int`, ctx `{item, who}` | How much a medpac or repair kit heals. |
| `enemy_think` | modifier | `float` | Seconds between the enemies' decisions: who to fight, where to move, when to throw. |
| `npc_scene` | modifier | `String`, ctx `{resref, appearance_id, body, instance}` | The scene a creature in a level is made from: a mining droid, a droid, a person, or a mod's own kind. |
| `npc_spawned` | event | `npc: Node3D` | A creature has been placed in a level and its model built: anyone but the player and companions. |

### Character and progress

| Hook | Kind | Value or arguments | What it's for |
|---|---|---|---|
| `xp_award` | modifier | `int`, ctx `{source, victim}` | Experience about to be given, for a kill or by the story. |
| `skill` | modifier | `int`, ctx `{key, skill}` | A character's total in a skill, used everywhere the game checks one: locks, computers, crafting, conversation. |
| `force_cost` | modifier | `int`, ctx `{key, power}` | What a Force power costs to use. |
| `level_up` | event | `key: String, level: int` | Someone has taken a level. |
| `item_added` | event | `resref: String, count: int` | Items have gone into the party's inventory. |
| `item_removed` | event | `resref: String, count: int` | Items have left the party's inventory: used, sold, broken down or taken by a script. |
| `can_equip` | modifier | `bool`, ctx `{key, slot, resref}` | Whether someone may put an item on. |
| `crafting_cost` | modifier | `int`, ctx `{station, item}` | The components or chemicals an item takes to make at a workbench or lab station. |
| `swoop_upgrade_cost` | modifier | `` | The credits the next level of a swoop upgrade costs. Return a new number to change it. |
| `swoop_upgraded` | event | `slot: int, level: int` | A swoop upgrade was bought at the swoop screen. |

### Story and world

| Hook | Kind | Value or arguments | What it's for |
|---|---|---|---|
| `conversation_started` | event | `conv: String, owner: Node` | A conversation has begun. |
| `conversation_ended` | event | `conv: String` | A conversation has ended, after its last scripts ran. |
| `global_changed` | event | `name: String, value: int` | One of the story's global numbers or booleans has changed. This is how the original scripts record progress. |
| `door_opened` | event | `door: Node3D` | A door has opened, by anyone or any script. |
| `container_opened` | event | `container: Node3D` | The player has opened a container: a footlocker, a corpse, a crate. |
| `script_run` | event | `script_name: String, owner: Node` | One of the original game's scripts is about to run. |
| `journal_updated` | event | `quest: String, state: int` | A quest's entry in the journal changed (a script's AddJournalQuestEntry moved it to another state). |
| `lore_found` | event | `lore_name: String` | A conversation named a person, place or event from the lore table for the first time; its card is about to show and the journal keeps it. |
| `echo_kind` | modifier | `String`, ctx `{module, index}` | What a Force Echo shows: a struggle, a hiding place or a voice. |
| `force_echo` | event | `module: String, index: int, kind: String` | The player meditated at a Force Echo and saw it; it's spent. |
| `area_discovered` | event | `module: String` | An area was entered for the first time. |
| `area_cleared` | event | `module: String` | Everything in an area was found. |
| `area_reward` | modifier | `Array`, ctx `{module}` | What clearing an area gives. |
| `chronicle_noted` | event | `entry: Dictionary` | A choice was kept in the Journal's CHOICES list. |

### Companions and alignment

| Hook | Kind | Value or arguments | What it's for |
|---|---|---|---|
| `influence_change` | modifier | `int`, ctx `{npc, influence, template}` | How much a companion's influence moves when a conversation or script changes it (ModifyInfluence). |
| `influence_changed` | event | `npc: int, influence: int, amount: int` | A companion's influence moved, after it was kept within 0 to 100. The game also says "Influence gained" or "lost" on screen. |
| `alignment_change` | modifier | `int`, ctx `{who, alignment}` | How far an alignment shifts: the player's, or a companion's (their own, or following the player's when influence pulls them). |
| `alignment_changed` | event | `who: String, alignment: int, amount: int` | An alignment shifted. |
| `dark_stage` | modifier | `int`, ctx `{alignment}` | How deep the dark side's marks show on the player's face: 0 for none, 1 to 4 for the four textures heads.2da gives each head (evil, very evil and so on). |
| `tactics_changed` | event | `key: String` | A companion's role or one of its tactics changed (the Character page's role and switches, or the Party page's settings). |

### Stores and minigames

| Hook | Kind | Value or arguments | What it's for |
|---|---|---|---|
| `store_price` | modifier | `int`, ctx `{store, resref, buying}` | What an item costs to buy at a store, or what the store pays for it. |
| `store_bought` | event | `store: String, resref: String, price: int` | The player bought an item. |
| `store_sold` | event | `store: String, resref: String, price: int` | The player sold an item. |
| `minigame_started` | event | `kind: String` | A minigame has begun: "turret" (the Ebon Hawk's gun on Peragus), "swoop" (the races on Telos and Nar Shaddaa) or "pazaak" (once the side deck is picked and the first card is dealt). |
| `minigame_finished` | event | `kind: String, result: int` | A minigame has ended. |
| `store_restock` | modifier | `Array`, ctx `{store}` | A store's stock after it restocks. |
| `haggle_roll` | modifier | `int`, ctx `{store, dc}` | A haggle's total at a store. |

### Lightsabers and forms

| Hook | Kind | Value or arguments | What it's for |
|---|---|---|---|
| `form_bonus` | modifier | `float`, ctx `{who, what}` | One of a form's numbers, as it applies right now: a lightsaber form (Shii-Cho to Juyo) or a Force form (Force Channel to Force Mastery). |
| `form_changed` | event | `key: String, kind: String, power: int` | Someone took up a form, or let one go. |

### Combat details

| Hook | Kind | Value or arguments | What it's for |
|---|---|---|---|
| `critical_range` | modifier | `Array`, ctx `{attacker, target}` | A weapon's critical numbers for one attack: how wide its threat range is and what a critical multiplies damage by. |
| `critical_hit` | event | `attacker: Node3D, victim: Node3D, multiplier: int` | A blow was a confirmed critical. |
| `saving_throw` | modifier | `int`, ctx `{who, which}` | Someone's Fortitude, Reflex or Will save bonus, whenever a save is rolled. |
| `effect_seconds` | modifier | `float`, ctx `{who, kind, amount}` | How long a timed effect lasts: a stun, a poison, a Force power's buff, a slow. |
| `effect_applied` | event | `who: Node3D, kind: String, seconds: float` | An effect landed on someone. |
| `grenade_effect` | modifier | `Dictionary`, ctx `{resref}` | What a grenade does when it goes off, read from its item. |
| `mine_set` | event | `mine: Area3D, type: int` | The player set a mine from a kit. |
| `force_throw` | modifier | `float`, ctx `{target, caster}` | How far a Force shove throws someone (Push, Wave, Whirlwind, Throw), with Force physics on. |
| `force_slam` | event | `who: Node3D, what: String, damage: int` | A thrown body hit something: a wall or crate, the floor below a ledge, or someone it flew into. |
| `guard_answer` | modifier | `String`, ctx `{attacker, victim}` | How the leader's own dodge, block or parry answers a blow. |
| `class_signature` | modifier | `String`, ctx `{key}` | A character's class signature. |

### Skills and checks

| Hook | Kind | Value or arguments | What it's for |
|---|---|---|---|
| `skill_check` | modifier | `int`, ctx `{who, skill, dc, what}` | A skill check outside combat: picking a lock, setting, disarming or recovering a mine, an enemy noticing someone in stealth. |
| `skill_checked` | event | `who: Node, skill: String, total: int, dc: int, passed: bool` | A skill check outside combat was made. |
| `dialogue_check` | modifier | `bool`, ctx `{conv, script, params, owner}` | Whether a conversation's line or reply is offered: the answer of the script that guards it. |
| `use_minigame` | modifier | `bool`, ctx `{kind, dc}` | Whether a lock, terminal or repair is played as a minigame rather than the dice. |

### Enemy behaviour

| Hook | Kind | Value or arguments | What it's for |
|---|---|---|---|
| `enemy_target` | modifier | `Node3D`, ctx `{enemy, choices}` | Who an enemy fights, chosen each time it's ready to act. |
| `target_score` | modifier | `float`, ctx `{enemy, target}` | How much an enemy wants a target: lower is likelier (distance, less a grace for its current target and the wounded, plus a little for crowding). |
| `enemy_action` | modifier | `String`, ctx `{enemy, target}` | What an enemy does this turn, once it has a target and isn't busy. |
| `enemy_power` | modifier | `int`, ctx `{enemy, target, powers}` | The Force power an enemy uses on its target. |
| `squad_role` | modifier | `String`, ctx `{enemy, squad}` | The role an enemy takes in a squad the first time it acts in a fight. |
| `squad_order` | event | `enemy: Node3D, order: String, target: Node3D` | An enemy in a squad was just told what to do. |

### Party and loot

| Hook | Kind | Value or arguments | What it's for |
|---|---|---|---|
| `companion_target` | modifier | `Node3D`, ctx `{member, leader}` | Who a companion fights. |
| `companion_action` | modifier | `String`, ctx `{member, target}` | What a companion does this turn. |
| `companion_power` | modifier | `int`, ctx `{member, target, powers}` | The Force power a companion uses. |
| `can_join_party` | modifier | `bool`, ctx `{npc, template}` | Whether a companion can be picked at party select. |
| `party_changed` | event | `members: Array` | Someone joined or left the party. |
| `container_loot` | modifier | `Array`, ctx `{container, key}` | What's left in a container when it's opened: a crate, a footlocker, a body. |
| `upgrade_fitted` | event | `item: String, upgrade: String, made: String` | An upgrade was fitted to an item at a workbench, or taken out. |
| `item_text` | modifier | `String`, ctx `{resref}` | An item's description where the inventory, the character's equipment and the workbench show it. |
| `combo` | event | `id: String, first: Node3D, second: Node3D, target: Node3D` | A party combo landed: two of the party acted on one enemy within a round, in a fitting pair. |
| `combo_damage` | modifier | `int`, ctx `{id, first, second, target}` | A party combo's extra damage. |
| `cache_found` | event | `module: String, index: int` | A hidden cache was opened. |
| `cache_loot` | modifier | `Array`, ctx `{module, index}` | What a hidden cache holds. |
| `order_given` | event | `order: String, members: Array` | An order was given to the party from the order wheel. |

### Progress and records

| Hook | Kind | Value or arguments | What it's for |
|---|---|---|---|
| `power_cast` | event | `caster: Node3D, power: int, target: Node3D` | A Force power was used. |
| `bestiary_updated` | event | `kind: String, count: int` | An enemy was beaten and counted in the bestiary. |
| `achievement_earned` | event | `id: String, name: String` | An achievement was earned (kept across games on this computer). |

### Positioning, mastery and bounties

| Hook | Kind | Value or arguments | What it's for |
|---|---|---|---|
| `position_edge` | modifier | `Dictionary`, ctx `{attacker, victim}` | What flanking, cover or a takedown out of Stealth Mode gives an attack. |
| `mastery_points` | modifier | `int`, ctx `{key, track}` | Mastery points an action earns towards a weapon kind or a form. |
| `mastery_rank` | event | `key: String, track: String, rank: int` | A weapon kind or a form reached a new mastery rank. |
| `unique_drop_chance` | modifier | `float`, ctx `{source}` | The odds named gear turns up. |
| `unique_found` | event | `id: String, resref: String` | Named gear was found and given to the party. |
| `bounty_taken` | event | `contract: Dictionary` | A contract was taken at a bounty board. |
| `bounty_reward` | modifier | `Array`, ctx `{contract}` | What a finished bounty pays. |
| `bounty_done` | event | `contract: Dictionary` | A bounty's last target was beaten. |
| `ambush_chance` | modifier | `float`, ctx `{module}` | The odds bounty hunters come as an area is entered. |
| `ambush` | event | `hunters: Array` | Bounty hunters came for the party. |

### Factions, lessons and side jobs

| Hook | Kind | Value or arguments | What it's for |
|---|---|---|---|
| `faction_points` | modifier | `int`, ctx `{faction, why}` | A change in standing with a faction. |
| `faction_changed` | event | `faction: String, points: int, rank: String` | A faction's rank of you changed. |
| `lesson_mark` | modifier | `int`, ctx `{lesson, why}` | Marks given toward one of Kreia's lessons. |
| `lesson_learned` | event | `id: String` | One of Kreia's lessons was learned. |
| `smuggling_pay` | modifier | `int`, ctx `{run}` | What a delivered smuggling run pays. |
| `smuggling_search` | modifier | `float`, ctx `{run, module}` | The odds cargo is searched as an area is entered. |
| `smuggling_done` | event | `run: Dictionary, delivered: bool` | A smuggling run ended. |
| `roadside_chance` | modifier | `float`, ctx `{module}` | The odds of a random encounter as an area is entered. |
| `roadside_event` | event | `id: String, choice: String` | A random encounter's choice was made. |
| `sim_score` | modifier | `int`, ctx `{challenge, wave, time}` | A combat simulator run's score. |
| `sim_done` | event | `challenge: String, score: int, medal: int` | A combat simulator run ended. |

<!-- hooks: end -->

**Adding a hook** (for the game's own code, not a mod): put it in `KotorMods.HOOKS`, call `Kotor.mods.modify(...)` or
`Kotor.mods.emit(...)` at the one place in the game where that decision is made, describe it in
`modding_wiki/data/hooks.json`, run `python3 modding_wiki/build_hooks.py` (it writes the wiki's page and the tables
above, and stops if a hook has no description), and test it in `tools/mod_test.gd`. With no mods,
`modify` hands the value straight back, so a hook costs nothing.

## How the game is put together

Everything runs through the `Kotor` autoload (`scripts/kotor/kotor.gd`, built on `kotor_game_play.gd` and `kotor_game_state.gd`). Its parts are child nodes, listed in
`Kotor.OWN_PARTS`.

| Part | File | What it owns |
|---|---|---|
| `Kotor.mods` | `scripts/mods/kotor_mods.gd` | Mod loading, hooks, settings, choices, save data |
| `Kotor.stats` | `kotor_stats.gd` | Character sheets, skills, feats, gear bonuses, XP, levels |
| `Kotor.force` | `kotor_force.gd` | Force powers and their costs |
| `Kotor.crafting` | `kotor_crafting.gd` | Workbench, lab station and upgrades |
| `Kotor.checkpoint` | `kotor_checkpoint.gd` | Saving and loading |
| `Kotor.world` | `kotor_world_state.gd` | What changed in each level (dead enemies, open doors) |
| `Kotor.events` | `kotor_world_events.gd` | Heartbeats, spawn, notice, damage and death scripts |
| `Kotor.encounters` | `kotor_encounters.gd` | Ambush triggers |
| `Kotor.quick` | `kotor_quick_items.gd` | Medpacs, grenades, stims |
| `KotorCombat` (static) | `kotor_combat.gd` | Attack rolls, damage, death |
| `KotorEnemyAI` / `kotor_party_ai.gd` | | How enemies and companions fight |
| Script engine | `kotor_script_engine.gd`, `kotor_engine_world.gd`, `kotor_engine_rules.gd`, `kotor_game_engine.gd` | Runs the original game's compiled scripts. Each NWScript function is a `_fn_<Name>` method, in one of the three layers |

What's already data, and can change without code:

| File | What it holds |
|---|---|
| `data/tuning.tres` (`KotorTuning`) | Feel numbers: enemy sight, grenade timing, crafting prices |
| `data/locks.tres` (`KotorLockRules`) | What locks say and how long picking takes |
| `data/uv_fixes.tres` (`KotorUVFixes`) | Texture placement fixes for particular models, meshes or textures: turn a picture over, scale or move it |
| `data/npc_skins.tres` (`KotorNPCSkins`) | Worn clothes for unarmoured townsfolk in the levels it names |
| `data/levels/<level>.tres` (`KotorLevelDef`) | One level's settings: a name to show, how bright its light is drawn, its fog, sky colour, ambient colour and exposure. A mod's own for a level takes its place (mod.json `"level_settings"`: a folder of them, or `change_level(def)` in main.gd) |
| `data/rules/**.tres` (`KotorFeatDef`, `KotorPowerDef`, `KotorClassDef`, `KotorCreatureDef`) | Changes to the game's feats, Force powers, classes and creature templates, laid over the rules Setup builds when they're read; only the fields set change. A mod's own come after (mod.json `"rule_overrides"`, or `replace_rule(def)`) |
| `data/levels.json` | The list of levels: where a new game starts, their order, which Setup builds |
| `import/kotor/rules.json` | The game's own rules from its tables: classes, skills, feats, powers, items, XP, crafting recipes, upgrades |
| `import/kotor/<level>/*.json` | Each level's objects, triggers, waypoints, scripts, lights and walkmesh |
| `import/kotor/dialogue/*.dialogue` | Conversations, with their conditions and scripts |
| `import/kotor/<level>/ncs/*.ncs` | The original compiled scripts, run as they are |

`import/` is built by the pipeline (Setup runs it on the player's computer) and gets overwritten. A mod must never edit it. It
replaces files from its own `.pck` or `.zip`, or changes behavior through hooks.

## More examples: content

Four examples of content, each in `mods_examples` and tested by `tools/content_mods_test.gd`:

| Mod | What it does | What it shows |
|---|---|---|
| Cantina Errand (`cantina_errand`) | A Twi'lek in the Citadel Station cantina asks for two medpacs, and pays for them | `add_quest`, a conversation of its own, `give_conversation`, `add_conversation_action` and `add_conversation_check`, `save_data` |
| Aqualish Trader (`aqualish_trader`) | The cantina's Aqualish sells field supplies | `add_store` and `open_store`, opened from its conversation |
| Clean Floors (`clean_floors`) | One of Peragus's floor textures replaced by a picture of its own | A texture overhaul: `mod.json` and pictures named as the game's, no script |
| Swoop Coach (`swoop_coach`) | Keeps your best swoop time, says the time to beat, pays a bonus for a new best | `minigame_started` and `minigame_finished`, a setting, `save_data` |
| Starlight Club (`starlight_club`) | A club on a planet of its own, and the singer Vex Tallon, who dances on its stage when you ask | `add_planet`, a `levels` folder (`modding/tools/new_mod_level.py`), `add_character`, `spawn_character`, a scene: `say`, `show`, `play_animation`, `begin_scene` (tested by `tools/mod_world_test.gd`) |

## More examples: Starter Mod and five gameplay mods

**Starter Mod** (`modding/examples/starter`) is a template to copy: a setting, a hook, events and saved state, each
commented. It starts switched off. It's the one example players get: Setup puts it in the `mods` folder beside the game,
and never over a copy the player has changed.

The game's project also has five gameplay mods, written to test the hooks (`tools/gameplay_mods_test.gd`). They aren't
in the download; they're here as ideas, with the hooks each one is built on:

| Mod | What it does | What it shows |
|---|---|---|
| Speedrun (`speedrun`) | A timer that skips loading and pauses, splits per level, a personal best | A HUD of its own, `level_loaded`, `run_finished`, a file kept between games |
| Injuries (`injuries`) | Heavy blows leave injuries with penalties until a medical station treats them | `damaged`, penalties through `attack_bonus`, `defense`, `damage_dealt` and `skill`, per-character save data |
| Power Cells (`power_cells`) | Blasters use charge from power cells, found in containers and on gunmen | A new item, `can_attack` and `attack_made`, `container_opened` |
| Pacifist Run (`pacifist`) | No XP for kills, more for the story, XP for enemies spared | `xp_award`'s source, `level_leaving`, a new-game choice |
| Lightsaber Duelist (`saber_duelist`) | A saber deflects bolts and sends some back; saber duels and blows get bonuses | `deflect_chance`, `deflected`, `KotorCombat.hurt` |


## Example: Hardcore

The test mod for mod support, in the game's project (`modding/examples/hardcore`; not in the download).

| Setting | Default | Hook |
|---|---|---|
| Enemy damage | ×1.5 against the party | `damage_dealt` |
| Enemy accuracy bonus | +2 for enemies | `attack_bonus` |
| Health comes back on its own | off | `regen_rate` |
| Medpac strength | ×0.5 | `heal_amount` |
| Shield recharge speed | ×0.5 | `shield_rate` |
| Force power cost | ×1.25 | `force_cost` |

**Ironman** (a new-game choice):

- Load is hidden in the pause menu (`can_load`).
- Falling ends the run with no reviving (`player_down` → `Kotor.all_is_lost()`).
- The autosave is deleted, and the game-over screen offers only a new game.

`tools/mod_test.gd` loads it from the `.zip` and from its folder, and checks every hook through the real game code.

### Other modes these hooks allow

**Survival**
- **Stats:** hunger and fatigue live in `save_data()`.
  - `heartbeat` and `level_leaving` lower them.
- **Consequences:**
  - `skill` and `attack_bonus` drop as they fall.
  - `regen_rate` is 0.
- **Recovery:** ration items come from the mod's `.pck`.
- **Supplies:** `container_opened` adds rations to loot.

**Bounty board**
- `died` counts kills by creature tag.
- `conversation_started` and `global_changed` follow the story.

## Status of mod support

- [x] `KotorMod` base class and the `Kotor.mods` part: `hook`, `modify`, `on`, `emit`
- [x] Loader: game folder, `user://mods` and the editor's `mods/`; folder or `.zip`; `load_after`; conflicts; `api` version
- [x] Hook calls in the places listed above, tested in `tools/mod_test.gd`
- [x] Each mod's section in the save, and a warning when the mod list differs on load
- [x] Mod settings in Options and on the Mods screen; choices on the new-game screen
- [x] A Mods screen on the title menu: on and off, load order, conflicts; changes apply with no restart
- [x] Replacing models, sounds and conversations by name (`models`, `sounds`, `conversations`), tested in `tools/mod_test.gd`
- [x] Hardcore in `modding/examples/`, packed by `modding/tools/pack_mod.sh`, used by the test
- [x] Export: an exported build loads a `.zip` from the `mods` folder beside the game. To check again: make
  `res://tools/mod_export_check.tscn` the main scene, take `tools/*` out of the preset's exclude filter, export, put
  `hardcore.zip` in `build/mods/`, run the app and look for `EXPORT CHECK: PASS`, then put both settings back
- [x] Hooks for stores and prices, influence, alignment and the dark side's marks, forms, the journal and minigames
- [x] The API locked for 1.0: `modding_wiki/api_lock.py` checks every release against `modding_wiki/data/api_lock.json`
- [x] 0.9.26: conversation patches, new feats, powers and classes from Resources, companions, HUD widgets and menu
  pages, enemy behaviour (`KotorAI`), 22 more hooks, `requires`, file conflicts picked per file, mod pages with links and
  changelogs, safe mode, and the dock's New mod, Check mod and Pack mod; six examples in `modding/examples/`, tested by
  `tools/modding_overhaul_test.gd`
