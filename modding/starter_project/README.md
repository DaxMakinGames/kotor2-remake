# KOTOR 2 Remake: mod starter project

A small Godot 4.7 project for making mods for the KOTOR 2 Remake, with code completion for everything in the game a
mod can use. You need Godot 4.7 and the game installed by Setup.

1. Open this folder in Godot (Import, then pick `project.godot`).
2. In the **KOTOR Mod Kit** dock (right side), press **Find the game…** and pick `KOTOR2.app`, `KOTOR2.exe` or
   `KOTOR2.x86_64` where Setup installed it.
3. `mods/my_first_mod` is a working mod to start from. Or press **New mod…** and pick what it does.
4. Press **Run in game**. The game starts with every mod in `mods/` switched on. Edit a file, save it, and the game
   reloads that mod while you play.
5. **Check** looks the mod over. **Package .zip** makes the one file players drop in their `mods` folder (in `dist/`).

`stubs/` is the game's API with empty bodies, only so the editor can complete and check your code. Don't put it in a
mod. The modding guide: https://daxmakingames.github.io/kotor2-remake/Mod-Starter-Project/
