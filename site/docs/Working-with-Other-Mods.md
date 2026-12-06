# Working with Other Mods

## Load order

Mods load in the order on the Mods screen. Each mod's hooks run in that order, each one getting the value the one
before returned. If your mod must come after another, say so in `mod.json`:

```json
"load_after": ["hardcore"]
```

The loader moves your mod after it, whatever order the player chose.

## Conflicts

If your mod can't work with another, list it:

```json
"conflicts": ["story_mode"]
```

The second one found isn't loaded, and the Mods screen says why. Use this sparingly: most mods can share hooks.

## Replaced files

List every game file your `.zip` replaces in `replaces`. When two mods replace the same file, the Mods screen says
which one wins (the later one).

## Good habits

- **Change the value you're given** in modifiers; don't overwrite it.
- **Start every resref with your mod's id:** items, and any keys you add.
- **Never write the story's globals.** Use `save_data()`.
- **Keep busy hooks cheap.**
- **Never bulk-load audio.** Load a sound when it's needed.

## Mods that need other mods

`"requires": ["power_cells >= 1.0"]` in mod.json: turning the mod on turns on what it needs, turning that off turns
off what needs it, it loads after them, and without them it doesn't load and the Mods screen says why ("needs Power
Cells 1.0 or later (0.9 is installed)"). `modding/examples/scavenger` needs Power Cells.

## For players: file conflicts, mod pages and safe mode

- **File conflicts** on the Mods screen lists every texture, model, sound and conversation two mods that are on both
  replace, and who wins now (the later in load order). Pick another mod for a file and that pick stays, and is saved
  with a collection.
- **Mod pages** show the mod's kinds and tags (and the filter can show one kind), its links, what it needs, and What's
  new from its changelog.
- **Safe mode**: if the game closed unexpectedly with mods on, the next start keeps them off and says which mod was
  loading; **Load my mods** or **Keep them off** (the Mods screen can load them later).
