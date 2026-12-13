# Modding

- **[The modding guide on the website](https://daxmakingames.github.io/kotor2-remake/Modding-Wiki/)**: start with [Your first mod](https://daxmakingames.github.io/kotor2-remake/Your-First-Mod/),
  [Recipes](https://daxmakingames.github.io/kotor2-remake/Modding-Recipes/) and [Bring a KOTOR mod over](https://daxmakingames.github.io/kotor2-remake/Bring-a-KOTOR-Mod-Over/). Every hook has a page in
  [the hook reference](https://daxmakingames.github.io/kotor2-remake/Hook-Reference/). (The same pages are in [wiki](wiki) here, to read offline.)
- **[starter_project](starter_project)**: a Godot 4.7 project to make mods in, with code completion for the game and the
  KOTOR Mod Kit dock (New mod, Check, Package .zip, Run in game with hot reload). Start with
  [the starter project guide](https://daxmakingames.github.io/kotor2-remake/Mod-Starter-Project/).
- **[examples/starter](examples/starter)**: the Starter Mod, a template to copy and edit (a setting, a hook, events,
  saved state). Setup also puts it in the `mods` folder beside the game. It starts switched off.
- **One example for each thing 0.9.26 added:** [attons_patter](examples/attons_patter) (changing lines of a
  conversation), [force_lash](examples/force_lash) (a new power, feat and class), [sela_companion](examples/sela_companion)
  (a companion), [field_notes](examples/field_notes) (a HUD widget and a menu page),
  [self_preserving_droids](examples/self_preserving_droids) (enemy behaviour), [scavenger](examples/scavenger) (needing
  [power_cells](examples/power_cells); loot, skill and item hooks) and [run_rules](examples/run_rules) (choices before a new game; Setup puts
  it in the `mods` folder too).
- **[tools](tools)**:
  - `pack_mod.sh <mod folder>`: packs a mod of scripts and JSON into `<id>.zip`.
  - `pack_art_mod.py <mod folder>`: packs a mod with pictures, models or sounds through Godot 4.7's import.
  - `kotor_texture_to_png.py <files or folder> --out <mod>/textures`: textures made for the original game, as `.png`
    files the right way up (needs Pillow).

The short guide is [Modding](https://daxmakingames.github.io/kotor2-remake/Modding/) on the website (MODDING.md here).
