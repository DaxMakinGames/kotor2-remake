# Known Issues

Things I already know about in the demo, so you don't need to report them (but if you find out more, add it to the
issue linked here, or open one). Last updated for **1.0.0**.

## Installing

- **macOS asks before opening Setup.** It isn't signed by Apple. Click **Done**, then **System Settings → Privacy &
  Security → Open Anyway**.
- **The first build takes a while.** That's normal: Setup converts every level from your copy of the game. If it
  stops, **Try again** carries on where it left off.
- **Windows and Steam Deck / Linux are experimental.** Both are new in 0.8.0 and only a few players have tried them so far.
  Setup may not find the game on every machine (choose its folder by hand), and the first build may fail somewhere the
  Mac's doesn't. Reports with Setup's **Show details** log (or **Copy report**) are the most useful thing you can send.
- **Setup 0.8.0 could freeze at the start of the build** with an empty details log (seen on Windows). Fixed in 0.8.1:
  press **Cancel** and run the new Setup.
- **Setup 0.9.0 stopped at "the mods" (step 4 of 27)** with "File exists" in its log, when the KOTOR 2 Community Patch
  (K2CP) was among the mods. Fixed in 0.9.5: run the new Setup.
- **Windows asks before running Setup** ("Windows protected your PC"): it isn't signed yet. **More info → Run anyway**.
- **Setup 0.9.10 and earlier stopped at the game data stage on a Steam Deck**, on the first level of Peragus. The
  Deck's own build of KOTOR 2 names its folders in lower case, and Setup only knew the Windows and Mac spelling. Fixed in
  0.9.11: run the new Setup.
- **On a Steam Deck, Setup runs in Desktop Mode.** It adds the game to Steam by itself; then play it in Game Mode
  ([Installing on Steam Deck and Linux](Installing-on-Steam-Deck-and-Linux.md)).

## In the game

- **0.9.8: a black screen after looting the body in the Peragus morgue**, with Kreia standing stiff on the slab. Her
  scene couldn't start, and the story couldn't go on past it. Fixed in 0.9.9: run the new Setup.
- **0.9.10: terminal and computer screens had a white haze over them**, and Peragus's star-map displays washed out to
  a white sheet. Fixed in 0.9.11.
- **A rare crash when changing level.** Seen once, going from the mining tunnels to the fuel depot. If it happens to
  you, the title screen offers to report it with its log, which would really help.
- **Controller support is new.** If a screen can't be used with a controller, or a button does the wrong thing,
  please report it. Controller buttons can't be rebound yet (keys can, in Options). Every button is in use in play,
  so the stick clicks do two things: tap L3 to switch character or hold it for Stealth Mode; tap R3 to send the party
  at your target or hold it to have them hold or follow. In the inventory, LT and RT change the filter, R3 the sort,
  X equips better gear and Y marks junk.
- **The map's markers** show exits and loot, not where a quest wants you to go: the original game's
  journal only says what to do, not where.
- **The map shows only rooms you've been in.** Saves from before 0.7.0 didn't keep track, so the map starts again
  from the room you load into.
- **Voices on the later Peragus levels** haven't all been checked. Missing or wrong lines are worth reporting.
- **Combat balance** (enemy numbers, XP) hasn't been tuned by hand yet. Enemies scale with the party since 0.9.10,
  so a fight can feel harder or easier than in the original; tell me which.
- **Some lighting and floors** may look too dark or patchy in places. Where you find one, the level and roughly
  where in it is all I need.
- **The Ebon Hawk and Telos are new** in 0.9.6 and haven't been played through end to end yet. Expect rougher edges
  there than on Peragus, and please report what you find.
- **Influence, the light and dark side, crystals and forms are new** in 0.9.8. Companions' conversations that
  depend on influence mostly come after Telos, so there's less to see of it yet; reports of a companion reacting
  wrongly are welcome.
- **New in 0.9.10 and 0.9.11 and not much played yet:** mines and Stealth Mode, the party's battle talk, the
  Enhanced Force powers, steam and dust. Reports of anything that looks or sounds wrong are welcome.
- **Swoop racing is new** in 0.9.9. At GO and after any crash the swoop sits in neutral until you shift up, as in the
  original. If the race seems to stop for no reason, please report where on the course it happened.
- **New in 0.9.14 and not much played yet:** Pazaak, and the smoother scenes (cameras, turns, fades, voices' echo,
  remarks over people's heads). If a scene looks wrong where it didn't before, which scene and roughly when is all I
  need.
- **Nar Shaddaa** (new in 0.9.23): every conversation on its nine areas is now played through in story order before
  each release, and they all open and finish. It still hasn't been played start to finish as a whole game, so
  expect rougher edges there than on Peragus or Telos: someone standing where they shouldn't, a scene that waits too
  long. Which level and who you were talking to is all I need.
- **New in 0.9.22 and not much tried yet:** mods' own characters, scenes, levels and planets, and expansions in Setup.
  Expansions have only been tried with a small test one, not yet with one of the big community expansions: if one
  doesn't build or its planet doesn't show, which expansion (and its version) is all I need. A planet an expansion
  adds after Telos is reached through the original's own scripts, which need the planets before it.
- **New in 0.9.21 and not much tried yet:** playing while Setup builds the rest, Repair, dropping a mod on Setup's
  window, and Before and after. If one of them does something odd, what you pressed and what Setup said is all I
  need. A door to a level Setup is still building stays shut until it's added.
- **New in 1.0.0 and not much played yet:** dodge, block and parry, glancing hits, class signatures and the order
  wheel (hold the pause key); the Minimal HUD (Options → HUD → Full brings the old one back) and menus without
  button hints; stores' buyback, restocking and haggling; factions, Kreia's lessons, smuggling runs, random
  encounters and the Ebon Hawk's combat simulator; areas counting what's left to find, the Journal's CHOICES and New
  Game Plus; and in Setup, adding a mod by hand. New Game Plus starts from any save of level 8 or more, as the game
  has no ending yet. If a parry doesn't land when it should, an encounter's fight never pays, or a mod added by hand
  is named wrongly, what you did and where is all I need.
- **Real-time combat is new on top of the original's dice.** With Options → Gameplay → Combat style on Classic, the
  original's rules alone are used, as before 1.0.0.
- **New in 0.9.28 and not much played yet:** the notification cards, the HUD fading back, the inventory's figure and
  slots, levelling up in steps, the save list's pictures and details, the new Character page, the store
  and workbench changes, the new loading screen, film-style conversation shots and controller button prompts. If a
  card doesn't show or shows twice, the inventory's figure looks wrong for someone, a level-up step won't let you go
  on, or a conversation's shot ends up behind a wall, what you did and where is all I need. Saves made before 0.9.28
  show only their place and time in the list, and still load. A save made in 0.9.28 can't be loaded by 0.9.27.
- **New in 0.9.26 and not much played yet:** difficulty's new numbers, party combos, hidden caches, the skill
  minigames, achievements and the bestiary; and for mods, safe mode, file conflicts and everything new for modders.
  If a combo, cache or minigame does something odd, or an achievement doesn't come when it should, what you did and
  where is all I need.
- **Hidden caches** are placed from each area's floor: now and then one may sit somewhere awkward to reach.
- **New in 0.9.25 and not much played yet:** respec, the build planner, staggering blows, Bounce light and the
  Enhanced screen looks. If a respec or a plan gives you something the rules shouldn't allow, or a level looks wrong
  with Bounce light on, what you did and where is all I need.
- **Bounce light is demanding.** On older or integrated graphics it can cost a lot of frame rate; it's off unless you
  turn it on.
- **Hologram recordings' teeth** show as a bright patch while they talk.
- **New in 0.9.20 and not much played yet:** the combat feats' animations and the defender's answers, the action
  queue, two lightsabers' paired duel moves, weapon sets, the new HUD and companions' grenades. If a fight looks or
  plays wrong, what you were doing and with which weapon is all I need.
- **Flurry's animation shows three strikes**, but by the rules it's one extra blow, so only two of them count.
- **Changing the kind of attack** (Flurry, Power Attack...) is Shift + attack on a keyboard only; there's no
  controller button for it yet.
- **Gestures in conversations** are picked from what's said in English, so they only follow the lines that open with
  a clear yes, no, greeting or shrug.
- **The planets after Telos aren't open yet**: the game says so if you set course for one.
- **Stores and the galaxy map are new** in 0.9.5. Peragus has no store, so they show up with Telos.
- **The party selection screen and Companion Settings are new** in 0.9.0. Peragus never asks for the party screen
  itself; open it from the Party page (**Choose party...**) to try it.

## Mods

- Mods can't add levels yet (they can replace models, sounds and conversations). See [Modding](Modding.md).
- Turning mods on or off takes effect at once, but models and textures already in a level change only when a level
  next loads. A mod that needs a restart says so on the Mods screen.
