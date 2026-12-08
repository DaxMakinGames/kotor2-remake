# KOTOR 2 Remake Modding Wiki

> [!WARNING]
> **Early access**
> Peragus and the Harbinger, the Ebon Hawk, Telos and Nar Shaddaa are rebuilt, and things are **expected to be broken**: missing
> features, bugs, rough edges. The project is an **engine recreation** of KOTOR 2: the original game's levels,
> scripts and rules running as they did, without modernizing its systems more than needed. Mod support follows the
> same idea. Its API is locked for 1.0: new hooks can be added, but nothing a mod relies on is removed or changed.
> See [Current limitations](getting-started/limitations.md).

Mods for the KOTOR 2 remake can change how the game plays, not just how it looks. A mod can make fights harder or
easier, add game modes like Ironman, add new items and outfits, change the original game's scripts, keep its own
saved state, and add to the world: characters and companions of its own, scenes, new levels and planets on the
galaxy map, new feats, Force powers and classes, lines in the game's conversations, HUD widgets and menu pages, and
enemies that fight its own way. All of that works without touching the game's files.

## Where to start

<div class="grid cards" markdown>

- **[Installing mods](getting-started/installing.md)**: where to put a mod, and the Mods screen.
- **[Your first mod](getting-started/first-mod.md)**: start from the Starter Mod, or write one in ten lines.
- **[Recipes](guides/recipes.md)**: short, complete mods for the common jobs, tested by the game.
- **[Bring a KOTOR mod over](guides/porting.md)**: what carries over from the original game's mods, and how.
- **[Packing and sharing](getting-started/packing.md)**: one `.zip` players drop in.
- **[Current limitations](getting-started/limitations.md)**: what mods can't do yet.
- **[Hooks explained](guides/hooks.md)**: how a mod changes the game.
- **[Hook reference](reference/hooks/index.md)**: every hook, with its arguments and an example.

</div>

## What a mod can do

| Kind of mod | How | Guide |
|---|---|---|
| Harder or easier play | Change damage, accuracy, healing, XP and Force costs as the game uses them | [Making a game mode](guides/game-modes.md) |
| A game mode (Ironman, survival) | New-game choices, events, your own saved state | [Settings and choices](guides/settings.md), [Saving](guides/saving.md) |
| New items, armor and outfits | Add items beside the game's own, with icons and textures | [Adding items](guides/items.md), [Outfits](guides/outfits.md) |
| Different story logic | Replace or wrap one of the original game's script functions | [Script functions](guides/script-functions.md) |
| Texture overhauls | A `textures` folder that replaces the game's textures by name | [Texture overhauls](guides/textures.md) |
| New models, sounds, conversations | Folders that replace the game's by name | [Recipes](guides/recipes.md), [Bring a KOTOR mod over](guides/porting.md) |
| Replacing data | Ship files at the game's paths, such as `res://data/tuning.tres` | [Packing](getting-started/packing.md) |
| Characters and scenes | Characters of your own, with a model, voice and conversation, and scenes with them | [Characters and scenes](guides/characters.md) |
| New levels and planets | Levels of your own, planets on the galaxy map, doors that lead to them | [New levels and planets](guides/levels-and-planets.md) |
| A few lines of a conversation | Change, add or hide single lines by their original ids; several mods at once | [Changing part of a conversation](guides/conversation-patches.md) |
| New feats, Force powers and classes | Resources made in the Inspector, with effect pieces and bonuses instead of code | [New feats, powers and classes](guides/new-rules.md) |
| Companions of your own | Full party members: party select, influence, gear, levels, battle cries | [Companions of your own](guides/companions.md) |
| HUD widgets and menu pages | A Control on the HUD, or a page of your own in the game menu | [HUD widgets and menu pages](guides/interface.md) |
| Enemy behaviour | A KotorAI class for a creature or template, and hooks on what enemies and companions choose | [Enemy behaviour](guides/enemy-behaviour.md) |
| Mods that need others | `"requires"` in mod.json, with versions | [Working with other mods](guides/compatibility.md) |

## The examples

- **[Hardcore](examples/hardcore.md)**: tougher fights and an Ironman mode. It uses most of the combat hooks.
- **[Prequel Robes](examples/prequel-robes.md)**: nine new robes added beside the game's own.
- **Starter Mod**: a template to copy and edit, in the `mods` folder beside the game (and the examples folder beside
  this wiki). It starts switched off. The two above are described here but aren't in the download.
- **One for each thing 0.9.26 added**, in the download repository's `modding/examples`: Atton's Patter (conversation
  patches), Force Lash (a new power, feat and class), Sela (a companion), Field Notes (a HUD widget and a menu page),
  Self-Preserving Droids (enemy behaviour), Scavenger (needing Power Cells; loot, skill and item hooks) and Run Rules
  (choices before a new game, also put in your `mods` folder by Setup).

The editor's **KOTOR dock** starts a mod for you (New mod), looks it over (Check mod) and packs it (Pack mod); see
[Packing and sharing](getting-started/packing.md).

> [!NOTE]
> **The rule every mod follows**
> Mods **add** and **hook**; they never edit the game's files. That's what lets several mods run together and be
> switched off cleanly.
