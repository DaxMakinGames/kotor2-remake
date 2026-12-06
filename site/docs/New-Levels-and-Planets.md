# New Levels and Planets

There are two ways a new place gets into the game:

- **A mod's own level**, in the game's level format, in your mod's `levels` folder. It's read straight from the mod,
  with no import. Players reach it through a door you link, a planet on the galaxy map, or `travel()`.
- **A classic KOTOR 2 expansion** (a mod that adds planets or areas to the original game). Setup builds its levels in
  with the game's own, running its installer as it would on the game. See below.

## A level of your own

Start from a working one:

```bash
python3 modding/tools/new_mod_level.py <your mod folder> mymod01 "Mymod: Landing Platform"
```

That writes `levels/mymod01/` in your mod: a room you can walk around in (a floor, four walls and a stage), its lights,
where you arrive, a waypoint called `MYMOD01_STAGE`, and a `planet.png` for the galaxy map. Add `"levels": "levels"` to
your `mod.json`.

Level names are up to 16 letters and digits. Start yours with something of your own so it can't meet the game's or
another mod's.

| File | What it is |
|---|---|
| `<room>.glb` | Each room's model (glTF). Every mesh keeps its own material unless `materials.json` gives it one of the game's textures |
| `rooms.json` | The rooms and where each goes: `[{"model": "mymod01a", "position": [x, y, z]}]` |
| `walkmesh.json` | Where characters can walk: each room's floor as triangles (`{"mymod01a": [x, y, z, x, y, z, ...]}`) |
| `materials.json` | `{}`, or `{"mymod01a": [{"node": "floor", "texture": "per_gr03"}]}` for one of the game's textures on a mesh |
| `lighting.tscn` | The level's lights and ambient light (a Godot scene) |
| `entry.json` | Where you arrive, which way you face (radians), and the level's name: `"Planet: Place"` |
| `instances.json` | Waypoints (places to arrive at or put a character), and the game's creatures, doors and placeables by template |
| `templates.json` | What those are: doors, placeables, creatures and triggers |
| `scripts.json` | Its scripts (`{"scripts": {}}` for none) |
| `loading.png` | Optional: its loading screen |

**Coordinates.** The level's files are the game's: z is up, x east, y north. A glTF room is y-up, as glTF always is:
`(x, y, z)` in Blender's glTF export is `(x, -z, y)` in the level's files. A room's model is placed at its `position`.

**Making rooms.** Model them in Blender and export glTF (`.glb`). Keep a room's floor in `walkmesh.json` matching its
model's floor; a mesh named `walk...` in the model is used as its floor too.

## Getting there

```gdscript
func _mod_ready() -> void:
    add_planet("mymod", {"name": "Mymod Prime", "text": "Climate: Arid\nTerrain: Mesas",
            "icon": "planet.png", "at": [640, 430], "module": "mymod01"})
    link_door("207tel", "CantinaDoor", "mymod01", "MYMOD01_STAGE")   # a door in a game level leads to yours
```

- **The galaxy map**: `add_planet` puts it on the map; Travel takes the ship straight to the level. `set_planet_open(key,
  false)` keeps it locked until you open it.
- **A door**: `link_door` sends one of a level's doors to yours, arriving at a waypoint.
- **Anywhere else**: `travel("mymod01", "MYMOD01_STAGE")`, from a conversation's action, say.

Put characters in it with `spawn_character` from `level_loaded` (see [Characters and scenes]((Characters-and-Scenes.md)).

## Classic expansions

A classic mod that adds planets or areas ships its levels as `.mod` files (and usually an installer, `tslpatchdata`).
Players get one into the remake through **Setup**:

1. Download it into the Downloads folder, or drop it on Setup's window.
2. Setup lists it on the Mods page under **Expansions: new planets and areas**, with its new levels. It's on unless
   it's switched off.
3. The build runs its installer, as it would on the game, but into the pipeline's own copy of the game: its tables,
   text, scripts and conversations are patched over TSLRCM's and the other mods'. Its new levels are built with the
   game's own, and a planet it adds to the galaxy map's table shows there.

Adding or removing an expansion builds the game data again, since it changes the game's tables and scripts as well as
adding levels. Setup's Mods page says so.

What doesn't come over yet: anything the game itself doesn't do yet (a planet after Telos is reached through the
original's scripts, which need the planets before it), and an installer's options beyond its default one.
