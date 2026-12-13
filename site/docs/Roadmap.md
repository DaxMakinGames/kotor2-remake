# Roadmap

Here's what's done, what I'm working on, and what's left before a 1.0. Checked boxes are done and tested.

> **Where things are right now (1.0.0):** the first full version: Peragus and the Harbinger start to finish, and the Ebon Hawk and Telos (0.9.6) and Nar Shaddaa (0.9.23), not yet played through. 0.9.8 adds influence, the light and dark side, crystals, forms and the journal across planets; 0.9.9 swoop racing; 0.9.10 skills in play, enemy scaling, party voices and mod conversations; 0.9.12 the Force wheel and every action on a controller; 0.9.14 Pazaak and smoother scenes; 0.9.20 combat feats you choose, the action queue, weapon sets, a new HUD and prestige classes; 0.9.21 playing while Setup builds, a faster build, Repair, and Peragus's holograms fixed; 0.9.22 mods that add characters, scenes, levels and planets, and classic expansions built in by Setup; 0.9.23 Nar Shaddaa, people in their own outfits and aliens with their own animations. 0.9.25 respec, a build planner, a restyled inventory and smoother, faster play. 0.9.26 difficulty levels, achievements, a bestiary, party combos, hidden caches and skill minigames, and a modding overhaul. 0.9.27 the website, and every conversation on Nar Shaddaa checked in story order. 0.9.28 a cleaner screen: one place for what you gain, a HUD that steps back, a rebuilt inventory, levelling up in steps, saves with pictures (one file each), clearer conversations with film-style shots, better stores, workbench and loading screens, and button prompts for every controller. 1.0.0 every screen the same with a controller, keyboard or mouse and a minimal HUD, real-time dodge, block and parry, class signatures and party orders, squads, Force physics and Force Echoes, mastery, named gear, bounties, factions, Kreia's lessons, smuggling, random encounters, the combat simulator, stores with buyback, exploring that pays, a chronicle of choices, New Game Plus and tools for making mods. Dxun and Onderon are next (1.1.0): see [Versions ahead](#versions-ahead).
> There will be bugs. What I'm going for is an engine recreation of KOTOR 2, meaning the original levels, scripts and
> rules running the way they did, with a few modern touches (graphics settings, optional HD textures, an installer
> that does the work for you). I'm one person, so I won't be able to fix, port or add everything.

> **It's free to use, and it always will be.** Download it, play it, mod it, share it. You just need your own copy of
> KOTOR 2. Nobody's charging for anything here.

**Jump to:** [The demo](#the-demo-peragus-and-the-harbinger) · [Planets](#planets) · [Game systems](#game-systems) ·
[Installer](#installer) · [Modding](#modding) · [Modernization](#modernization) · [Platforms](#platforms) ·
[Stability](#stability) · [Releasing](#releasing) · [Legal](#legal)

---

## The demo: Peragus and the Harbinger

**Playable now**
- [x] The whole route: medbay, T3-M4, the mining tunnels, the fuel depot, the airlock, the dormitories, Kreia, the
      Harbinger, the hangar and the escape
- [x] Combat, Force powers, companions (switch with V), party orders
- [x] Character creation, male and female
- [x] Workbench, lab station and item upgrades
- [x] Saving and loading (dead enemies stay dead, open doors stay open)
- [x] Kreia's wake-up scene
- [x] Options for graphics, sound, controls and rebinding, subtitles, HUD scale and colors

**Still need to check by hand**
- [ ] T3-M4's walking, running, shooting and the lower camera
- [ ] Atton not gliding, his voice lining up with the text, blinking
- [ ] Floors and lighting in every room
- [ ] Combat balance (enemy numbers and XP)
- [ ] Voices on the later Peragus levels
- [ ] Crafting prices
- [ ] A full playthrough by someone who isn't me (this is where you come in)

**Before I call the demo finished**
- [x] A known-issues list ([Known Issues](Known-Issues.md))
- [x] Gamepad support in every menu (first version)

## Planets

Every planet goes through the same three steps. First I **build** it (the pipeline converts it from your copy). Then
it's **walked** (every area toured: rooms, doors, containers, conversations and scripts). Then I **check** it by playing it myself.

| Planet | Build | Walk | Check | Version |
|---|---|---|---|---|
| Peragus (mining facility) | ✅ | ✅ | in progress | 1.0.0 |
| The Harbinger | ✅ | ✅ | in progress | 1.0.0 |
| Telos: Citadel Station | ✅ | ✅ (the swoop race too, 0.9.9) | in progress | 1.0.0 |
| Telos: the surface and the academy | ✅ | ✅ | in progress | 1.0.0 |
| The Ebon Hawk and the galaxy map | ✅ | ✅ | ⬜ | 1.0.0 |
| Nar Shaddaa | ✅ | ✅ | in progress | 1.0.0 |
| Dxun | ⬜ | ⬜ | ⬜ | 1.1.0 |
| Onderon | ⬜ | ⬜ | ⬜ | 1.1.0 |
| Dantooine | ⬜ | ⬜ | ⬜ | 1.2.0 |
| Korriban | ⬜ | ⬜ | ⬜ | 1.3.0 |
| The Ravager | ⬜ | ⬜ | ⬜ | 1.4.0 |
| Malachor V, the endings and credits | ⬜ | ⬜ | ⬜ | 1.4.0 |

## Versions ahead

1.0.0 is the remake's first full version: everything up to Nar Shaddaa, with every system the rest of the game
needs. Each version after it adds a planet, with its story checked scene by scene, as Nar Shaddaa was. The order
follows the original's: after Telos the Ebon Hawk can go to any of them, and each is built to work whichever comes
first.

| Version | What it adds |
|---|---|
| 1.0.0 (out now) | Peragus, the Harbinger, Telos, the Ebon Hawk and Nar Shaddaa |
| 1.1.0 | Dxun and Onderon: the Mandalorian camp, Iziz and the civil war |
| 1.2.0 | Dantooine: Khoonda, the ruined Enclave and the mercenaries |
| 1.3.0 | Korriban: the Sith Academy and the Valley of the Dark Lords |
| 1.4.0 | The Ravager, Malachor V and the endings |

Saves carry over from one version to the next, and Setup's Update adds each planet's levels without building the
rest again.

## Game systems

Peragus doesn't use any of these, so they'll show up along with the planets that need them.

- [x] Stores (buying and selling) and credits (0.9.5)
- [x] The galaxy map (0.9.5)
- [x] Influence and companion conversations: influence from 0 to 100 starting at 50, "Influence gained" and "lost" on
      screen, and companions' alignment following yours as influence pulls them (0.9.8)
- [ ] Training companions as Jedi
- [x] The full party, and swapping members (the party selection screen, 0.9.0)
- [x] Companion settings: orders, when to heal, how to fight, which powers (0.9.0)
- [x] Levels as data: a new level needs no game code, only building (0.9.0)
- [x] Lightsabers: colour crystals that change the blade (every colour's saber is built), and the seven lightsaber forms
      and four Force forms at the numbers their descriptions give (0.9.8). Building one is the story's: its scripts run as written
- [x] Prestige classes: all six (0.9.20)
- [x] Light and dark side: companions' own alignment and its Force costs, and the dark side's four stages on your face (0.9.8)
- [x] Swoop racing on Telos (0.9.9), as the original's own scripts run it
- [x] Skills in play: mines found, disarmed, recovered and set (Awareness, Demolitions), and Stealth Mode (0.9.10)
- [x] Enemies scaled to the party, as autobalance.2da has it (0.9.10)
- [x] The party's own voice sets in play: battle cries, pain, low health, mines, stealth, falling behind (0.9.10)
- [x] Pazaak, by the original's rules: side decks from the inventory, opponents' decks from pazaakdecks.2da, wagers, end scripts (0.9.14)
- [x] The journal across planets: grouped by planet, the latest news first, new updates marked, each quest's earlier entries (0.9.8)
- [x] Enemies' combat feats (Power Attack, Flurry, Critical Strike...) and critical hits (0.9.6)
- [x] Your own combat feats, chosen per attack, with the original's animations for each and the defender's answers;
      the action queue; two weapon sets; difficulty settings (0.9.20)
- [x] Every original script function the game calls: every built level has all it calls, swoop racing's too (0.9.9)
      (tools/level_functions.py lists any that are missing)

## Installer

The Mac installer builds the game from your own copy of KOTOR 2, so nothing from the original game is in the download.

- [x] Finds KOTOR 2 (Steam or GOG) and the mods you've downloaded
- [x] Comes with its own Python and Godot, and only downloads Blender if you don't have it
- [x] One screen, one Install button. It tells you what's missing and notices when you've downloaded it
- [x] Shows progress and time left. If you cancel or it stops, Try again picks up where it left off
- [x] Turns the HD texture packs into mods you can switch off
- [x] Works with either TSLRCM build (PC or Switch)
- [x] Checks your free disk space first
- [x] Quick updates: replaces only the game when the game data hasn't changed
- [x] Unpacks mod downloads (.7z, .zip, .rar) by itself, so there's nothing to unzip
- [x] Tested from scratch on one level
- [x] Tested from scratch on every level, start to finish in the window
- [x] Play while it builds: the first level is installed and playable, and the rest are added while you play (0.9.21)
- [x] Builds faster: the next levels' rooms built side by side, and the characters step in seconds (0.9.21)
- [x] Checks every level at the end, the way the game will read it, and Repair builds again only what's broken (0.9.21)
- [x] TSLRCM from the Steam Workshop in one click, mods dropped on the window from anywhere, and before-and-after
      pictures for mods that change textures (0.9.21)
- [ ] Tested on a second Mac
- [ ] Windows
- [ ] Linux and Steam Deck (the pipeline reads the game's folders in any case since the SteamOS fix; an install there
      is still to be tested)
- [x] Fits bigger screens: opens sized to the display, and can be resized
- [x] Checks the game works before you launch it the first time (0.9.21)

## Modding

**Done**
- [x] Drag-and-drop mods: put a `.zip` or folder in the `mods` folder next to the game
- [x] A Mods screen with an on/off switch for each mod, icons, a picture gallery, and each mod's name, author,
      version and description
- [x] Collections, so you can save a set of mods under a name ("Hardcore playthrough", "HD overhaul") and switch
      between them
- [x] Load order, plus a "Find best order" button that sorts mods by what each one asks for
- [x] 50 hooks into the game's rules and story (damage, healing, XP, Force costs, influence, alignment, stores and more)
- [x] New-game choices (like Ironman) and saved data for each mod
- [x] New items and outfits that sit alongside the game's own
- [x] Texture overhauls that replace the game's textures by name
- [x] Packing tools and example mods (the Starter Mod, the Starlight Club) in [modding/](https://github.com/DaxMakinGames/kotor2-remake/tree/main/modding)
- [x] Characters of a mod's own (their own model, voice and conversation) and scenes with them (0.9.22)
- [x] New levels in a mod (a starter level to build from: `modding/modding/tools/new_mod_level.py`), planets on the galaxy
      map, and doors sent to them (0.9.22)
- [x] Classic expansions (new planets and areas) built in by Setup, each with its own installer (0.9.22)
- [x] A modding guide ([Modding](Modding.md))

**Later**
- [x] Put the modding wiki online: the website, https://daxmakingames.github.io/kotor2-remake/, which also replaces the Wiki tab (0.9.27)
- [x] Hooks for stores, influence, alignment, forms, the journal and minigames (0.9.8)
- [x] Replacing models, sounds and conversations
- [ ] A big community expansion built in by Setup and played through (0.9.22 was tried with a small test one)
- [x] Lock the modding API for 1.0, so new hooks can be added but nothing gets renamed or removed (0.9.8: every release is
      checked against the lock)

## Modernization

I'm keeping this light on purpose. The original's look and rules come first.

- [x] Modern graphics settings, resolution and frame rate options
- [x] HD textures as optional mods (Vanilla Planets HD, Vanilla Characters HD)
- [x] Modern menus that still feel like the original
- [x] Rebindable controls and accessibility options
- [x] Controller support: every action on a pad, menus with the d-pad and A/B, the right stick for the camera and
      the Force wheel, button names in prompts, vibration (new: tell me about any screen that doesn't work with it)
- [x] Quicksave and quickload (F5, F9), and the last three autosaves kept
- [x] A combat log on the HUD, with the dice rolls if you want them
- [x] A conversation log (K), and replies you've already chosen greyed out
- [x] Camera options: field of view, over-the-shoulder, swinging behind you as you walk
- [x] Lightsaber trails, and Enhanced Force effects (light, shockwaves, lightning arcs), with the originals as an option
- [x] Loot shows how an item compares with what you're wearing
- [x] Quest updates on a card as they happen; the map shows exits and loot not taken
- [x] A combat pause (Space, or B), and auto-pause when a fight starts or someone in the party falls
- [x] Companion tactics per companion: when to use a medpac, chase or stay back, which Force powers
- [x] Text size, a readable font (OpenDyslexic if installed), and camera shake options
- [x] Enhanced effects (Classic keeps the original's): glow, filmic tone mapping and soft shadowing in corners;
      lightsabers that light the room; glowing blaster bolts and scorch marks; layered explosions with a look per
      grenade type; hit flashes and shield ripples (VFX plan)
- [x] Enhanced Force powers, holograms, steam and screens (the rest of the VFX plan)
- [x] Better lighting where the original's lighting is broken: screens no longer wash out, rooms with no baked light
      keep their ambient light, and Nar Shaddaa's tunnels are lit to see by (levels.json light_scale, ambient_scale)
- [x] Menus checked on widescreen and high-resolution displays (21:9, 4K-class Retina, Steam Deck)
- [x] A changelog (public/CHANGELOG.md): add each version's lines to it with its release notes
- [x] Contact shadows: everyone stands on the floor (Enhanced)
- [x] Inventory: filters, sorting, junk sold all at once at a store, and "Equip better" within the original's rules
- [x] A new HUD: a square portrait, rounded bars, the shield as a glow round the health bar, and the action slots in
      one tray (0.9.20)
- [x] AgX tone mapping for Enhanced (bright sabers, neon and lightning roll off to white instead of clipping), at the
      original's brightness
- [x] Whole-screen looks (Enhanced): a haze in poison gas, Force Speed, stun, fear and valor on you, and the dark side's
      stages, each an Inspector resource (scenes/vfx/screen/)
- [x] Bounce light (an option, Enhanced): the original's baked light kept, with lamps, sabers, bolts and explosions
      lighting the rooms live and bouncing (SDFGI)
- [x] Rooms the original left without baked light get it baked by Setup (a level's Bake Rooms; the Jekk'Jekk Tarr's
      vent tunnels)
- [x] Edited in Godot: each level's settings (data/levels/), NPC clothes and texture fixes as resources, the menus'
      pieces in the theme (mods can reskin it), and a KOTOR dock in the editor for the data jobs

## Platforms

- [x] Mac (Apple Silicon)
- [ ] A signed Mac app, so you don't have to right-click and choose Open (that needs Apple's $99/year developer program)
- [ ] Windows (it'll warn you the app isn't signed)
- [ ] Linux and Steam Deck (the pipeline reads the game's folders in any case since the SteamOS fix; an install there
      is still to be tested)
- [x] Fits bigger screens: opens sized to the display, and can be resized
- [ ] Minimum and recommended specs, actually measured
- [ ] Load times and frame rates measured in the heaviest scenes

## Stability

- [x] Saves remember which mods you had on, and warn you if that's changed
- [x] A crash notice: if the game closed unexpectedly, the title screen says so and offers to report it with its log
- [ ] A rare crash on a level change (I've seen it once, going from the mining tunnels to the fuel depot)
- [ ] Demo saves loading in later builds, or at least a clear message if they can't
- [ ] All the automated tests passing on every release build

## Releasing

- [x] Test builds on GitHub with the Mac installer
- [x] A readme with what it is, what you need and how to install it
- [x] Screenshots
- [x] A known-issues list
- [x] A bug report form on GitHub, and **Report a Bug** in the game that fills it in for you
- [x] A changelog ([Changelog](Changelog.md))
- [x] The version number on the title screen
- [ ] A credits screen in the game
- [ ] A short video

## Legal

This is a fan project built on Lucasfilm's game, and these are the rules I stick to so it stays on the safe side.
(I'm not a lawyer, so this isn't legal advice.)

- [x] **No original game files** in any download or on this page. The installer builds everything from your own copy.
- [x] **Community mods come from your own downloads**, with links and credits ([Community Mods](Community-Mods.md)).
- [x] **Free to use, always.** No price, no paid builds, no donations tied to the game.
- [x] **Clearly unofficial.** Not affiliated with or endorsed by Lucasfilm, Disney, Obsidian, Aspyr or EA.
- [ ] Pick a proper open licence for my own code, so "free to use" is official
- [ ] An unofficial name and logo (no official logos or box art)
