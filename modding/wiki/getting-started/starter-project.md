# The mod starter project: a mod in 10 minutes

The starter project is a small Godot project made for writing mods. The editor knows the whole game, so it completes
names and catches mistakes as you type. One button runs the game with your mod in it, and saving a file reloads the
mod while you play.

You need:

- the game, installed by Setup;
- [Godot 4.7](https://godotengine.org/download) (the standard version, not .NET);
- the starter project: **[KOTOR2-Remake-Mod-Starter.zip](https://github.com/DaxMakinGames/kotor2-remake/releases/latest/download/KOTOR2-Remake-Mod-Starter.zip)**,
  a download with every release (or the `modding/starter_project` folder of the
  [releases repository](https://github.com/DaxMakinGames/kotor2-remake/tree/main/modding/starter_project)).

## 1. Open it (1 minute)

1. Unzip it (or copy the `starter_project` folder) anywhere you like.
2. In Godot's Project Manager, press **Import**, pick its `project.godot`, then **Import & Edit**.
3. The **KOTOR Mod Kit** dock is on the right. Press **Find the game…** and pick `KOTOR2.app` (Mac),
   `KOTOR2.exe` (Windows) or `KOTOR2.x86_64` (Linux) in the folder Setup installed it to.

## 2. Run the mod that's there (2 minutes)

`mods/my_first_mod` is a working mod. Open its `main.gd`:

```gdscript
extends KotorMod

func _mod_ready() -> void:
	add_option(&"xp_multiplier", "Experience multiplier", TYPE_FLOAT, 1.5, 0.5, 3.0, 0.25)
	hook(&"xp_award", func(xp: int, _ctx: Dictionary) -> int:
		return roundi(xp * float(setting(&"xp_multiplier"))))
```

Press **Run in game**. The game starts with every mod in the project's `mods/` folder switched on, straight from
there, without copying anything. Load a save and win a fight: the experience is 1.5 times what it was.

## 3. Change it while you play (2 minutes)

Leave the game running. In Godot, change `1.5` to `3.0` and save. The game notices, reloads your mod, and says
**Reloaded My First Mod** at the bottom of the screen. Your next fight gives three times the experience. You don't need
to restart. Reloading takes a mod's hooks off, reads its files again and runs `_mod_ready` again.

Typing `Kotor.` or `hook(&"` shows what's there. The `stubs/` folder is the game's own classes with empty bodies, only
there so the editor knows them. Don't put it in your mod.

## 4. Find the hook you need (2 minutes)

In the game, open **Mods** from the title screen or the pause menu, then **Make and share → Hook playground**.

- The list has every hook. Search it: `damage`, `died`, `xp`.
- Pick one and press **Watch**. The log shows each time the game uses it, with what it was given. Play a little and
  look.
- Write a line in the box and press **Run snippet**. For a modifier, the box is the body of `func run(value, ctx)`:
  `return value * 2` doubles it. For an event, the event's own arguments have their names: for `died`, `print(who)`.
  It takes effect at once. **Stop snippet** or closing the playground takes it off.

When a snippet does what you want, move it into your mod's `main.gd` as a `hook(...)` or `on(...)`.

## 5. Change a conversation without code (2 minutes)

**Make and share → Conversation patcher** opens any of the game's conversations as lines, with the answers each line
offers. Pick a line or an answer, type, and press:

- **Change line** to change what someone says;
- **Change answer** or **Hide answer** for one of your answers;
- **Add answer** for a new answer, leading to any line of the conversation or ending it.

Type a mod's name and press **Save to mod**. The changes go into that mod as a
[conversation patch](../guides/conversation-patches.md) (`conversation_patches/<conversation>.json`), and the mod is
switched on. Several mods can patch the same conversation, so yours won't stop another mod's changes from working.

## 6. Check, package and share (1 minute)

Back in Godot:

- **Check** looks over `mod.json`, the files it names, your hook names and your conversation patches.
- **Package .zip** makes `dist/<id>.zip`. That's the file players drop in their `mods` folder (they don't unzip it).
  Editor files are left out.

To pass on a whole setup (the mods you have on, their settings and your difficulty and play options), use
**Make and share → Share codes**. **Copy** gives a code starting `K2R1-`. Someone else pastes it into **Use a code**,
sees what it would turn on and off and which mods they don't have, and presses **Use this setup**.

## When something goes wrong

- An error in your mod's scripts is counted against your mod. The game tells you once (**A mod had an error**), and your
  mod's page in **Mods** lists the errors with their file and line. A bug report names the mod too.
- If the game closes unexpectedly with mods on, the next start keeps them off and offers to load them. If one of your
  scripts was running, the message names your mod.
- No Godot? A mod is still just a folder with `mod.json` and `main.gd`, and [Your first mod](first-mod.md) makes one
  by hand. **Make and share → Reload mods when their files change** turns on hot reload for the mods folder beside
  the game.
