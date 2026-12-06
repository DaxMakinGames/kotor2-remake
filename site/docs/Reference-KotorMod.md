# Reference KotorMod

Every mod script `extends KotorMod` (`scripts/mods/kotor_mod.gd`).

## Override

| Function | When |
|---|---|
| `_mod_ready()` | Once every mod has loaded, in load order. Set up your hooks, settings and items here |

## Hooks

| Function | What it does |
|---|---|
| `hook(name: StringName, fn: Callable)` | A [modifier]((Hooks-Explained.md): `fn(value, ctx: Dictionary) -> value` |
| `on(name: StringName, fn: Callable)` | An [event]((Hooks-Explained.md): `fn(...)` with the event's arguments |
| `script_function(name: String, fn: Callable)` | [Replace an NWScript function]((Replacing-Script-Functions.md): `fn(args: Array, vm, original: Callable) -> Variant` |

## Settings and choices

| Function | What it does |
|---|---|
| `add_option(key, label, kind, default, low = 0.0, high = 1.0, step = 0.1)` | A setting; `kind` is `TYPE_BOOL`, `TYPE_INT` or `TYPE_FLOAT` |
| `setting(key) -> Variant` | Its current value |
| `add_new_game_choice(key, label, choices: Array, default_index = 0, text = "")` | A choice made when a new game starts |
| `choice(key) -> Variant` | This game's choice |

## Saving

| Function | What it does |
|---|---|
| `save_data() -> Dictionary` | Your part of the save: change it freely |

## Items

| Function | What it does |
|---|---|
| `add_item(resref: String, data: Dictionary) -> bool` | A new item. False if the name's taken. See [Item fields]((Reference-Item-Fields.md) |
| `give_item(resref: String, count = 1)` | Puts an item in the party's inventory |

## Characters

See [Characters and scenes]((Characters-and-Scenes.md).

| Function | What it does |
|---|---|
| `add_character(key, def: Dictionary) -> int` | A character of your own: `name`, `tag`, `appearance` (the game's appearance it starts from: skeleton, animations, walk), `body` and `head` (models of yours, or the game's), `body_texture`, `head_texture`, `conversation`, `faction` (`"friendly"`, `"neutral"`, `"hostile"` or a number), `hit_points`, `level`, `idle` (an animation it loops while it stands). Returns its appearance number |
| `spawn_character(key, where = null, facing = null) -> Node3D` | Puts it in the level: `where` is a waypoint's tag, a `Vector3`, a node to stand beside, or `null` for beside the player |
| `play_animation(who, clip, seconds = 0.0, speed = 1.0) -> bool` | Plays one of the game's animations (`"dance"`, `"dance1"`, `"pause1"`...) or its body's own: once (`0`), for `seconds`, or until told otherwise (`-1`) |
| `walk_to(who, where, run = false)` | Walks there (a waypoint's tag, a node or a `Vector3`). `await` it to wait until they arrive |
| `face(who, target)` | Turns to face a node or a point |
| `say(who, text, voice = "")` | A line over their head, with a voice of yours (`sounds` folder, by name) and the mouth moving. `await` it |
| `wait(seconds)` | `await wait(1.5)` |
| `begin_scene()`, `end_scene()` | Hold the controls (a cutscene) and give them back; the camera goes back to the player at the end |
| `show(who, distance = 2.4, wide = false)` | The camera on someone: their face, or the whole of them with `wide` |
| `fade(to_black: bool, seconds = 0.6)` | Fades the screen out or back in. `await` it |

## Levels and planets

See [New levels and planets]((New-Levels-and-Planets.md).

| Function | What it does |
|---|---|
| `travel(module, waypoint = "")` | Goes to a level, the game's or a mod's, as a door to it would |
| `link_door(module, door_tag, to_module, to_waypoint = "")` | A door in a level leads to another level instead |
| `add_planet(key, def: Dictionary)` | A planet on the galaxy map: `name`, `text`, `icon` (a picture in your mod), `at` (`[x, y]` on the game's 800 × 600 map), `module` and `waypoint` (where Travel takes you), `open` |
| `set_planet_open(key, open: bool)` | Whether it can be chosen yet |

## Files and logging

| Function / field | What it is |
|---|---|
| `mod_path(file: String) -> String` | The full path of a file in your mod, for `load()` and the item fields |
| `write_log(text: String)` | A line in the game's log, marked with your mod's id |
| `id: String` | From `mod.json` |
| `info: Dictionary` | All of `mod.json` |
| `folder: String` | Where your files are: a folder path, or `res://mods/<id>` for a `.zip` |
