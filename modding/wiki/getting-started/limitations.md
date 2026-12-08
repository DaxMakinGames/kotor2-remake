# Current limitations

> [!WARNING]
> **Read this first**
> This is early access: **Peragus and the Harbinger, the Ebon Hawk, Telos and Nar Shaddaa** are rebuilt. Things are
> expected to be broken, and not everything can be fixed, ported or implemented. The project recreates the original
> engine: the game's own levels, scripts and rules, without modernizing its systems more than needed. Most of the
> limits below are planned to go; some may never, since the aim is to recreate the original engine, not rebuild it.

## What a mod can't do yet

| Limitation | What to do instead |
|---|---|
| **Only part of the game exists**: Peragus, the Harbinger, the Ebon Hawk, Telos and Nar Shaddaa | Mods that hook rules and items work everywhere the game goes later. New places come as a mod's own levels or a classic expansion |
| **A game level's layout can't be changed**: its rooms and floor are the game's | Add a level of your own (`levels` folder) and send a door to it with `link_door` |
| **A replaced model can't move walls or floors**: the walkable layout comes from the game's walkmesh | Change how a room looks, not its shape underfoot |
| **Hooks exist for 80 decisions and events** ([the hook reference](../reference/hooks/index.md)): combat details, skill checks, how enemies and companions fight, loot, stores, influence, alignment, forms and minigames among them | Ask for a hook: each one is a small change in the game |
| **A folder mod's `main.gd` is read as source**: no `class_name`, no `preload` of files beside it | `load(mod_path("..."))`, or pack it into a `.zip` |
| **Windows, Linux and the Steam Deck are experimental**: mods work there as on a Mac, but are tested less | Tell me what breaks |
| **A classic KOTOR 2 mod brings only its pictures and models** ([Classic KOTOR 2 mods](../guides/classic-mods.md)) | Its scripts, conversations and tables would need porting: hooks, items and the mod's own conversations do most of it |

## Classic KOTOR 2 mods

Years of KOTOR 2 mods were made for the original's Override folder. Put a classic mod's folder (as you downloaded it,
unpacked) in **`KOTOR2 Classic Mods`** in your Downloads folder, and Setup's next build lays what the remake can use
over the game it builds from:

- **Used:** textures (`.tga`, `.tpc`, `.dds`, with their `.txi`) and models (`.mdl`, `.mdx`), by name, as the original
  would. A texture or model mod usually just works.
- **Not used:** scripts, conversations, templates and tables (`.ncs`, `.dlg`, `.utc`, `.2da` and the like), and
  TSLPatcher installers (`tslpatchdata`). The remake runs the game's own story with TSLRCM's fixes; a mod's version of
  one of those was never tested with it. To bring one over, rebuild it as a mod of this game: the wiki's
  "Bring a KOTOR mod over" shows how.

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

The API itself is **locked for 1.0** (version 1): hooks, their arguments and context keys, `KotorMod`'s methods and `mod.json`'s fields can be added to but never removed or changed. Every release is checked against the lock (`modding_wiki/api_lock.py`).

## Known rough edges in the game itself

The demo's own bugs affect mods too: a hook can only be as right as the system it hooks. If something your mod
changes behaves oddly, check whether it does the same with every mod off before blaming your mod.
