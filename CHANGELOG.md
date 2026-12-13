# Changelog

What changed in each version, newest first. Every release's full notes, with downloads, are on the
[releases page](https://github.com/DaxMakinGames/kotor2-remake/releases).

## 1.0.0 (2026-12-13)

The first full version: Peragus, the Harbinger, Telos, the Ebon Hawk and Nar Shaddaa, with every system the rest of
the game needs. Each version after this adds a planet: **1.1.0** Dxun and Onderon, **1.2.0** Dantooine, **1.3.0**
Korriban, then **1.4.0** the Ravager, Malachor V and the endings ([Versions ahead](RELEASE_CHECKLIST.md#versions-ahead)).
0.9.28 and 0.9.29 were never released on their own: everything in them is part of 1.0.0, listed after the new things.
Setup builds the game data again with this version (Update does it for you).

- **Combat between turn-based and real time.** The original's dice still decide a fight, and now the one you play can
  answer for themselves: **dodge** (Alt, or a quick tap of Sprint in a fight) dashes out of the way, **block** (Caps
  Lock or the right mouse button, LT in a fight) takes the weight off a blow and turns bolts aside with a lightsaber,
  and a block started just as a blow lands **parries** it, staggering the attacker for a critical riposte. Near misses
  **glance** for part of the damage, on both sides. Options → Gameplay → Combat style: Classic keeps the original's
  rules alone.
- **Every class has a signature:** Soldiers' glancing hits bite harder, Scouts slip more blows, Scoundrels find more
  criticals, Guardians parry and block better, Consulars' powers cost less, Sentinels never take a glancing hit. It's
  shown beside the class on the Character page.
- **Orders for the party.** Hold the pause key (Space, or B) and a wheel of orders opens round the middle of the
  screen: attack my target, defend me, hold here, follow me, regroup, stay out of it, for everyone or one companion. A
  tap still pauses the fight.
- **Enemies fight as squads:** shooters keep their distance, others circle round, a leader rallies the rest, the badly
  hurt fall back, and on Hard and Master they take cover behind crates and consoles, which now really stop shots.
- **Force powers with weight:** Push, Wave, Whirlwind and Throw throw enemies through the air, into walls and off
  ledges, and **Force Echoes**, shimmering spots in each area, show a ghostly scene when you meditate there.
- **Mastery, named gear and bounties.** Each weapon kind and Force form ranks up with use; rare named gear drops from
  bosses and hidden caches; bounty boards on Telos and Nar Shaddaa offer contracts, and bounty hunters come for you as
  your name spreads. Takedowns from Stealth Mode, flanking and cover all count.
- **Stores** keep what you sold to buy back, restock what gets used up, and let you haggle once a visit with Persuade.
- **Factions:** the Republic, Czerka, the Exchange and the Mandalorians each think something of you, from Hated to
  Honoured, and it changes prices, bounty pay and how often hunters come.
- **Kreia's lessons:** five lessons learned by how you play, up to three active, growing with her influence.
- **Side jobs:** cargo runs between Telos and Nar Shaddaa (with searches on Republic ground), random encounters with a
  choice to make between areas, and the Ebon Hawk's **combat simulator**, against holograms, for a score and medals.
- **Exploring pays:** each area counts its containers, hidden caches and Force Echoes on the Map page; finding a new
  area gives experience and finding everything in one pays.
- **The game remembers:** the Journal keeps your choices that moved the light or dark side or a companion's influence,
  and loading a save recalls the last one. A reply that leads to a skill check shows your rank against what it needs.
- **New Game Plus** from any save of level 8 or more: your level, powers, gear and credits carried into a new story,
  with tougher enemies every time round.
- **One way to play, whatever you hold.** Every screen works the same with a controller, keyboard or mouse: something
  is always selected, one highlight glides between controls, A or Enter confirms and B or Esc goes back everywhere,
  and the pointer hides while a controller is in use. Controls lets you change each action's controller button too.
- **A minimal HUD.** Only what the moment needs: no button hints anywhere, no page icons or compass, the hotbar only in
  a fight, health as bars that show in a fight or when someone's hurt, plates only on who's fighting you. Options →
  HUD → Full brings everything back.
- **Steam Deck:** dynamic resolution holding 30, 40, 60 or 120 fps, Steam's on-screen keyboard for text, the pause menu
  after a sleep, and FSR 2 at 40 fps from the first start.
- **Smoother and faster:** Nar Shaddaa's freeze after arriving is gone, loads are 15-25% shorter, and characters far
  away cost less to animate. Options → Graphics → Draw distance.
- **Setup:** the build shown planet by planet (the ones to come say which version brings them), and **Add a mod...**
  on the Mods page: a mod saved anywhere is recognised from the [What's compatible](https://daxmakingames.github.io/kotor2-remake/Whats-Compatible/)
  list and named as it is there.
- **For modders:** 43 new hooks ([New in 1.0.0](https://daxmakingames.github.io/kotor2-remake/New-for-Modders/)),
  a conversation patcher, a hook playground, share codes and hot reload in the Mods screen, mod errors named by mod,
  and the **mod starter project** as a download with each release.

### Also in 1.0.0 (first planned as 0.9.29)

- **Screens laid out as the original's, in the remake's colours.** A thin frame with corner brackets round each menu
  screen, and the pages as a row of icons (Inventory, Character, Abilities, Party, Journal, Map) with the open page's
  name boxed beside them.
  - **Character:** the figure on the left beside the alignment bar (Light to Dark), Level Up and Auto Level Up over
    it when a level is waiting, the stats table on the right (each attribute's score and modifier, vitality, Force,
    Defense and the saves), experience and what the next level needs under it, and Close, the name and class and the
    party's faces along the bottom.
  - **Abilities** (once Powers) has Skills, Feats and Force powers.
  - **Containers** open as a box in the middle: the items with their pictures, then Get Items, Switch To Give Items
    (put something of yours in) and Close.
  - **Level up** lists its steps down the right as numbered circles, done ones filled, this one gold.
  - **HUD:** the action bar sits bottom left, an arrow over and under each slot to change what it holds, the chosen
    thing's name over the bar and what the slot does under it; the party bottom right with Solo, Stealth and Pause
    beside it; the pages as icons along the top right.
- The action queue's timer now runs round the edge of its box instead of a circle that cut through the corners.
- **Companion roles.** Each companion's Character page has a role, one press setting their orders and every
  tactic. Four switches change it from there: Medpac under 30%,
  Grenades, Force powers and Stay back. It works mid-fight, and the Party page's Companion Settings offer the same
  roles.
- **Combat with more weight.** Damage numbers take the colour of the damage (blaster, fire, cold, ion, a saber's own),
  and a critical comes up larger with a "!" and a shake. A critical nudges the camera whoever in the party lands or
  takes it, and the last enemy of a fight going down slows the game for a moment. The action queue shows the round as a
  ring sweeping round it; click the round under way to clear everything lined up behind it. An enemy's health bar shows
  its swing winding up, brightening just before it lands.
- **Conversations feel more like a film.** The bars have soft edges and the corners darken, the background goes
  softly out of focus at any effects quality but Low, the replies sit on their own panel in a book face with the one
  you're on glowing, and what a reply does shows as small icons: light, dark, a skill check, or the companion's face
  with ▲ or ▼.
- **Lore.** The first time a conversation names a person, place or event (Revan, Telos, the Mandalorian Wars...), a
  small card says what it is, and the journal keeps it under Lore. Options → Gameplay → Lore cards turns them off.
- **A holo-map while loading:** the planet as a turning hologram, where you're going marked on it with a line out to
  its name, and a bar of cells filling beneath.
- **Swoop upgrades.** The swoop race's scripts always asked for upgrades that the original's cut screen never let you
  buy. Now ShowSwoopUpgradeScreen opens a swoop screen, and once you've raced the workbench has a Swoop button: the
  Engine raises every gear's speed by a fifth a level and the Thrusters raise acceleration by half, three levels each,
  for credits.
- **Closer to the original's own numbers.** This update reads more of the original game's tables, so Setup rebuilds the
  game data:
  - **Class Defense.** Every class has its own Defense bonus again, by level (a Scoundrel +2 at first, +6 from level
    12), and so do enemies. The Character page shows it as part of Defense.
  - **Bodies.** How far each creature sees, how far its head turns, its size's small Defense bonus or penalty, how near
    a blade has to come to strike it (a big beast can be hit at its edge) and what a hit shows: blood in its colour,
    sparks for a droid.
  - **The camera** starts at each area's own distance and tilt, as the original set them (the field of view stays
    yours, in Options).
  - **Health comes back at the original's rate** on Normal: a little every few seconds out of a fight, more with
    Constitution and Treat Injury. Story and Easy bring it back faster, Hard and Master slower.
  - **Mira's workbench.** With Mira in the party the workbench has her own list, her wrist-launcher rockets
    among it.
  - **Companion roles** take the original's names: Aggressive, Defensive, Ranged, Stationary and Jedi Support (with
    Passive kept), and when a story script sets a companion's behaviour it picks the matching role.
- **Languages.** The remake's own words can be translated: drop a .po file in a mod's `translations` folder and
  pick it in Options → Accessibility → Language. The original's conversations stay as they are. `translations/kotor_ui.pot`
  lists everything there is to translate.
- **Screen readers.** With a screen reader running, buttons that show only a picture (gear, hotbar slots, party faces)
  say what they are, and messages, cards and conversation lines are read as they come.
- **Smoother in a fight.** Damage numbers and hit effects are reused rather than made new each time, and parts of the
  HUD and the game that only wait for something to change now sleep until it does.
- Fixed an error when leaving a level with hidden caches in it (and the same mistake in three other places).
- For mods: `add_lore()`, and the hooks `tactics_changed`, `lore_found`, `swoop_upgrade_cost` and `swoop_upgraded`.

### Also in 1.0.0 (first planned as 0.9.28)

- **One place for what you gain.** Experience, the light and dark side, influence (with who), credits, items the story
  gives you, journal updates, achievements, new party combos, hidden caches and levels all slide in as cards in the
  top right, one under another, and wait while a menu or conversation is open. Quick messages like "Not enough Force"
  stay the short line at the top.
- **The HUD steps back.** A few seconds out of a fight, the party, the action bar and the compass fade to faint; a
  fight, a hit, low health, a HUD key or the mouse brings them back. Switch it off in Options → Gameplay → HUD
  steps back.
- **Inventory, rebuilt.** The chosen party member stands in the middle as they are in the level (drag to turn them),
  with their slots around them: pick a slot to see only what fits it, or to take it off. Z and X (L3 on a controller)
  change who; equipping puts it on them. What an item would change shows side by side with what's worn.
- **Levelling up, one step at a time:** your attribute point, skills, Force powers, feats, then a review where
  anything can be changed. The suggested pick is marked on each step (your build plan's, if you made one), Use
  suggested picks fills in the rest, and the next waiting level follows straight on, then any companion you level by
  hand.
- **The Character page, laid out again.** Your party along the top as faces (their level on a badge, a gold dot when a
  level waits; Z and X, or the triggers, move along), a banner with Level up now when a level is waiting, and a header
  with your portrait, gear (each piece opens the inventory on its slot), experience, vitality and Force, and your
  alignment's stage by name ("Leaning to the light", "Fallen") beside your face as it is now. A companion shows their
  influence, orders and whether they've something to say. Attributes mark the ones your class relies on, each with a
  bar; skills, feats and Force powers share one panel, the powers grouped Light, Universal and Dark with a filter for
  what you can afford now. It fits a Steam Deck's screen and fills an ultrawide one.
- **Saves with pictures.** Each save shows its picture in the list, and beside it where you were, your character, the
  quest you were on, your party's faces, your level, time played and credits (for saves made from now on).
- **Conversations:** with Reply hints on, a reply is named on its right when it moves you to the light or dark side or
  changes a companion's influence.
- **Stores and the workbench, like the inventory.** A store filters by kind (LB and RB), sorts by name or price,
  marks what would be better for the party member it's compared on (Z and X, or the triggers, change who), shows the
  comparison side by side, and buys or sells several at once (left and right, or - and +). The workbench creates and
  breaks down several at once, breaks down all your marked junk in one go, and shows what an upgrade would change for
  whoever carries the item before you fit it.
- **Loading screens** name the planet, show the quest you're following and your party's faces and say what's being done
  under the bar. A level's textures now load in the background with its
  models, so the bar moves more evenly and loads are a little quicker.

- **Conversations move like a film.** The shot holds while someone keeps talking and cuts when someone else speaks,
  goes over your shoulder when the replies come up, eases in at the start, and pushes slowly in on a long line.
  Switch it off in Options → Gameplay → Film-style conversations.
- **Controller prompts match your controller.** Xbox, PlayStation, Nintendo and Steam Deck controllers each get their
  own button names, and the interact prompt draws the button itself. They change as soon as you pick up the
  controller or touch the keyboard, and Options → Controls → Button prompts can set them by hand.
- **Saves are one file now** (`.ksav`, with the picture and summary inside), smaller and quicker to write. Older saves
  still load, and the next save in that slot is the new kind.
- **Pick on the slot.** Hold a medpac, shield or grenade slot's key (or right-click the slot) and what you carry opens
  just above it: left and right, then the key again or Enter, puts another in the slot. A tap still uses it, and a
  click on a slot now uses it too.
- **Upgrades that add flat damage now do.** Grips, edges, crystals and power cells marked "Damage Bonus: 1" to "5"
  add it to every hit, and the character sheet and comparisons count it.
- **Less text on screen.** The help lines under options and companion settings, the inventory's slot line, the
  loading screens' tips and the save list's prompts are gone; only what each control does is shown.
- A long Force power's name no longer runs into its cost on the character page, the inventory's tabs line up with the
  other pages', and items a script gives you show their own name.
- **For modders:** `notify()` puts a card of your mod's on the same stack.

## 0.9.27 (2026-12-07)

A quick update from 0.9.26: the game data stays as it is, so Update takes about a minute. Your saves, settings and mods
are kept.

- **A website**, [daxmakingames.github.io/kotor2-remake](https://daxmakingames.github.io/kotor2-remake/), in place of
  the Wiki tab: installing on each system, updating, the FAQ, known issues, mods, and every guide for making them, with
  a page for each hook. The Mods screen has a **Making mods** button that opens the guides.
- **Nar Shaddaa, checked scene by scene.** Every conversation on its nine areas has been played through in story order,
  and they all open and finish. The errors it turned up are fixed: one when a companion's last conversation partner
  had just left, and others from the low-health pause, feat bonuses and scripts looking for someone removed mid-fight.
- **The Refugee Sector's people** are lit instead of standing as silhouettes, and **Goto's yacht** is a little brighter.
- **For modders:** the guide on enemies' tactics is now called Enemy behaviour.

## 0.9.26 (2026-12-06)

Updating from 0.9.25 builds the game data again (it now keeps the conversations' text, which mods that change single
lines need), so like a first install it needs your copy of KOTOR 2, TSLRCM and the full build's disk space. Your saves,
settings and mods are kept. Saves made in 0.9.26 don't load in older versions.

- **Difficulty that changes how fights go.** Each level now sets enemies' damage and accuracy, how cleverly they fight
  (powers, grenades, going for the wounded), how fast you recover after a fight and the credits you find. Normal is
  still the original game's balance; **Master** is new, and **Custom** gives a slider for each. Change it any time in
  Options.
- **Records**, a new page in the game menu after Map: **32 achievements** (kept across your games, some hidden until
  you earn them), a **bestiary** of every kind of enemy you've beaten (more of their numbers show the more you beat,
  and where you met them), and your **fight stats**.
- **Party combos.** Two of the party acting on one enemy within a round can combine: a Force push then a blade, a stun
  then a finishing blow, crossfire from two blasters, and three more to find. The Party page lists the ones you've
  found.
- **Hidden caches** in every area: small stashes nobody sees until someone in the party passes an Awareness check
  nearby, with credits and something useful inside. They're in the same places every game.
- **Lock, terminal and repair minigames**, if you want them (Options → Gameplay → Skill checks). Your skill widens the
  target and slows the marker; the original's dice stay the default.
- **Holograms look solid**: the mouth and eyes no longer show through the face.
- **The build planner** has the menus' look, **Respec** sits beside the character's name, and the credits badge is
  simpler.
- **Smoother play.** Levels you've been to load faster, and a room full of enemies is lighter to run.
- **Saves:** a save made by a newer version of the game says so and won't load, and an older save's missing details
  start as in a new game.
- **Mods:**
  - **Mods that need other mods** say so: turning one on turns on what it needs, and the Mods screen says what's
    missing.
  - **Safe mode:** after a crash with mods on, the next start keeps them off and names the mod that was loading.
  - **File conflicts:** when two mods replace the same file, you pick which wins, file by file.
  - **Mod pages** show kinds, links, what a mod needs and what's new in it; the filter can show one kind.
  - The Mods screen points out mistakes in a mod in plain words.
- **Run Rules**, a mod Setup now puts in your `mods` folder (switched off): turn it on for random loot and a choice of
  levelling speed before a new game.
- **For modders** (see MODDING.md):
  - Change single lines of a conversation, several mods at once.
  - Add feats, Force powers and classes from Resources, with no code for what they do.
  - Add companions of your own, HUD widgets, menu pages, enemy behaviour and achievements.
  - 30 more hooks, 80 in all, and save-data upgrades for your mod's own data.
  - New mod, Check mod and Pack mod in the editor.
  - Seven new example mods, in `modding/examples`.

## 0.9.25 (2026-12-05)

A quick update from 0.9.24: the game data stays as it is, so Update takes about a minute. Your saves, settings and mods
are kept. Saves made in 0.9.25 don't load in older versions.

- **Respec**, once a playthrough for you and each companion, from the character page. You rebuild your character from
  their attributes (class and looks kept, back to level 1 with your experience, so the levels come back to choose);
  a companion goes back to how they joined, keeping their gear. Feats and powers the story gave are kept.
- **A build planner** (Plan build... on the character page): the levels ahead, up to 20 or beyond, with a feat,
  powers and an attribute point to choose for each, checked against the rules as the plan goes on, and a prestige class
  to aim for. Plans are kept in your saves.
- **Heavier hits land.** A critical or heavy blow staggers its target with the original game's own animation, not just
  a flinch.
- **The inventory, restyled.** Each item's icon sits in a tile with how many you have on its corner; gear shows an
  arrow up or down against what you're wearing, with the number that changes most; worn gear shows its wearer's face. A
  long list switches to slimmer rows by itself.
- **A double-bladed lightsaber** no longer keeps one blade lit while it's put away: both come out when you fight.
- **Smoother play.** Levels you've been to before load faster, the next level starts loading as you walk up to its
  door, and characters you can't see do less work. Effects are prepared when the game is built, so the first explosion
  or Force power no longer stutters.
- **Enhanced looks.** Truer colours and brightness (AgX), and the screen itself shows poison gas, Force Speed, being
  stunned or afraid, and how far you've fallen to the dark side. **Bounce light**, a new switch in Options → Graphics, lights
  rooms live from their lamps, sabers and explosions on top of the original's lighting (it asks more of your graphics
  card).
- **Options** has two switches back that had gone missing: Glow on things to loot, and Cinematic bars.
- **Three rooms of Nar Shaddaa** that the original left unlit get their lighting baked in, when Setup builds the game
  data fresh (a new install).
- **For modders:** each level's light, fog and sky are settings a mod can change, and the menus' look is a theme a
  mod can reskin. See MODDING.md.

## 0.9.24 (2026-12-01)

A quick update from 0.9.23: the game data stays as it is, so Update takes about a minute. Your saves, settings and mods
are kept.

- **Gas in the Jekk'Jekk Tarr.** Gassing a room from the vent terminal fills it with a green cloud (it showed as
  explosions), and the gas in Visquis's ambush fills his chamber (it couldn't be seen at all).
- **Goto's Yacht.** The second companion you send to rescue you comes along: only the one you play as had appeared.
  The rescue switches you back with both of them in your party.

## 0.9.23 (2026-11-30)

Nar Shaddaa. Updating from 0.9.22 builds the game data again (Nar Shaddaa's levels, and new outfits, weapon models and
skies for the levels you have), so like a first install it needs your copy of KOTOR 2, TSLRCM and the full build's disk
space. Your saves, settings and mods are kept.

- **Nar Shaddaa** after Telos: the Refugee Landing Pad, the Refugee Sector, the docks, the Entertainment Promenade, the
  Jekk'Jekk Tarr and Goto's Yacht, with their conversations, voices and scenes. It hasn't been played through end to
  end yet.
- **The skylines** are drawn clear of the fog and the right way up, and the levels are a little brighter.
- **People dressed as they should be.** Everyone wears their armour's own outfit and colours, and the refugees and
  slaves of the Refugee Sector wear worn clothes instead of the miners' tan jumpsuit.
- **Aliens and beasts animate with their own moves:** Gamorreans, Ithorians, the Hutt, kath hounds, cannoks and the
  Toydarian, no longer stuck in a T-pose or moving like droids. A Wookiee's eyes and teeth stay on his face.
- **The right weapons.** A Gamorrean carries his battleaxe (it was a short sword) and a Wookiee his warblade (it was a
  double sword); the pike and staff fold and extend in one piece; armour past the ninth colour (robes, Khoonda
  armour) shows its own.
- **People coming over to talk.** Someone who calls out to you talks as they come (Quello on the landing pad), instead
  of a long silent walk that read as having to go to them. Someone a trigger sends to start a conversation runs when
  far off and follows you if you move.
- **The conversation camera** opens on the speaker's face from the way they're turning.
- **People who can't reach their spot** stop instead of walking in place.
- **The official wiki** on the GitHub page: installing on each system, updating, Setup, a FAQ, known issues, bug
  reports and the modding guide.

## 0.9.22 (2026-11-29)

A quick update from 0.9.21: the game data stays as it is, so Update takes about a minute. Your saves, settings and mods
are kept.

- **Mods can add to the world.** Characters of their own (with their own model, voice and conversation), scenes (the
  camera on someone, lines spoken, the game's animations, the controls held until it's over), levels of their own,
  planets on the galaxy map, and doors that lead somewhere new. The modding guide has two new pages: Characters and
  scenes, and New levels and planets.
- **A starter level for modders.** `modding/tools/new_mod_level.py` writes a level you can walk around in, with its
  floor, lights, a waypoint and a picture for the galaxy map, to build your own from.
- **A new example mod, the Starlight Club** (`modding/examples/starlight_club`): a club on a planet of its own, and the
  singer Vex Tallon, who dances on its stage when you ask her to.
- **Expansions in Setup.** Classic KOTOR 2 mods that add new planets or areas are built in: Setup finds them in your
  downloads (or dropped on its window), lists them on the Mods page under **Expansions: new planets and areas** with a
  switch each, runs each one's own installer on its copy of the game (never the game itself), and builds its new
  levels with the game's. Adding or removing one builds the game data again.

## 0.9.21 (2026-11-29)

A quick update from 0.9.20: the game data stays as it is, so Update takes about a minute. Your saves, settings and mods
are kept.

- **Play while Setup builds.** A first install builds the level a new game starts in first and installs it, and
  **Play now** appears. The other levels are built while you play. A door to one that isn't ready yet says so, with
  about how long is left, and opens once Setup has added it. Pausing or closing Setup after that carries on with only
  the levels left.
- **A faster build.** The characters step took over a minute on every level, and now takes seconds. On computers with
  the cores and memory for it, the next levels' rooms are built at the same time as the current one.
- **Every level checked.** At the end, the installed game reads every level it has, the way it will when you play, and
  Setup says if anything is missing. **Repair**, on Setup's Welcome page for an installed game, runs the same check and
  builds again only the levels with missing parts.
- **Mods in Setup.** **Subscribe in Steam** opens TSLRCM's Workshop page in the Steam app, and Setup moves on by itself
  once Steam has downloaded it. A mod saved anywhere can be dropped on Setup's window. A mod that changes the game's
  textures has **Before and after**: your game's picture and the mod's, with a slider between them. Setup also lets you
  know when the first level is ready, when it's done, or if it stops, even while it's in the background.
- **Holograms.** The recorded logs on Peragus's terminals show faces the right way round (they were scrambled), with
  finer scan lines up close and the whole figure on its pad. A recording draws itself in when it starts and breaks up
  into static when it ends, skips as each fragment begins, and its voice sounds recorded. A log you've played shows as
  played in every one of the terminal's menus.

## 0.9.20 (2026-11-28)

Updating from 0.9.14 builds the game data again (prestige classes, Bao-Dur's Remote, the original's combat animations
and its attack icon are in it), so like a first install it needs your copy of KOTOR 2, TSLRCM and the full build's
disk space. Your saves, settings and mods are kept.

- **Combat feats you choose.** Shift + attack picks a plain attack, Flurry, Power Attack or Critical Strike (Rapid
  Shot, Power Blast or Sniper Shot with a gun), at the rank you have. Each swings the original's own animation for it,
  and the one it's aimed at answers with the matching parry or stagger. Two lightsabers fight the original's paired
  duel moves, blades use all five of their attacks, misses are dodged, and a saber turning a bolt plays its deflection.
- **An action queue**, as the original kept one, at the bottom middle of the screen: the round under way with its
  progress and the moment the blow lands, and up to three more lined up behind it, each with its icon. Click one to
  take it out.
- **Weapons.** Two weapon sets each, swapped with **Z** (or holding right on the d-pad). Each kind of weapon has its
  own stance and swings, a blow that lands holds both fighters for a moment, melee fighters step in to their weapon's
  reach, the left hand stays on staffs, double-bladed sabers and rifles, and guns fire from the barrel with their own
  bolts (ion blue, disruptor green, sonic rings, the bowcaster's heavy quarrel, repeaters in bursts).
- **Lightsabers** with Effects Enhanced: a solid blade with a white-hot core going to the crystal's colour, snapping
  out of the hilt and sliding back, its hum rising with the swing. A double-bladed saber now shows both blades.
- **A new HUD.** A square portrait, rounded health and Force bars with the numbers showing for a moment when they
  change, and the shield as a blue glow round the health bar that breaks away ("Shield down") when it's gone. The
  action slots sit in one tray, greyed when there's nothing to use, with a dot for each kind you can switch to, and
  quieter out of a fight. The use prompt sits near the middle of the screen with only its key and name, and a dot for
  each thing in reach when there's more than one.
- **Companions.** Their tactics can now throw grenades (never, when outnumbered, or freely) and keep Force back for
  healing. A speech mark on a companion's portrait means talking to them would open something new. People look
  around: fighters at their foe, people noticing you as you pass, companions glancing your way (Options: Characters
  look around).
- **Animation.** Starts, stops and turns step the feet properly, strides follow how fast someone really moves, and
  people nod, shake their heads, shrug and gesture through conversations, by what they're saying and how.
- **Rules.** Difficulty in Options (Story, Easy, Normal, Hard), enemies that keep on their target and go for the badly
  hurt, all six prestige classes, Bao-Dur's Remote following him, a card for experience and the light and dark side,
  a spotted mine's blast shown on the floor, datapads kept in the journal, a duel's rules on screen, and combat feats'
  and Force forms' numbers on the character sheet and Powers page.
- **Menus.** Your credits on every menu page, top right; damage on the character sheet as a range ("8–43"); the
  level-up page in the newer pages' look; the journal's quest updates on a card in place of a pinned objective.
- **Fixed:** a remark from something you went to (a body you searched) couldn't be skipped; now a click, Space or
  **E** moves it on outside a fight. A plasma torch cuts its door open, and one explosive opens a door explosives can
  open, instead of many tries. A lit square no longer shows under Force powers.

## 0.9.14 (2026-11-26)

Updating from 0.9.13 builds the game data again (Pazaak's decks, the new story messages and the movies at full size
are in it), so like a first install it needs your copy of KOTOR 2, TSLRCM and the full build's disk space. Your saves,
settings and mods are kept.

- **Pazaak.** The card game is in, against the original's opponents and their side decks, with winning, losing and
  walking away from the table as the original's scripts expect. Duels keep their rules: break one (a weapon in a fist
  fight, say) and you forfeit.
- **Scenes that flow.** Conversation cameras glide through their moves instead of turning sharply at each mark, and
  people ease round to face each other instead of snapping. A step into place slides; a longer one fades them out and
  back in. Someone a scene removes fades away as in the original, and someone it brings in fades into sight, so a stunt
  double hands over to the real character without a pop. Room animations blend, staged blows land with their sound and
  a flinch, and the subtitles step aside while a scene acts something out.
- **Voices.** Conversation voices carry the echo of the room the speaker is in. Lips move more naturally and stay a
  hair ahead of the voice, and a line with no lip-sync file still moves the mouth. A remark in passing shows over the
  speaker's head with their name, not in the corner of the screen. Companions' battle cries move with them and don't
  repeat the same line twice running.
- **Movies.** Shown at their full size (1600 wide, where they were 1280), cleaner and with every movie's sound at the
  same level. Each fades in and out instead of cutting, a skip fades away, and a level you're travelling to loads
  while the movie plays, so you arrive as it ends instead of waiting on a loading screen. A level change that names
  its own movies now plays them.
- **Story and scripts.** Datapads and story messages open in their own box, map pins appear, and many smaller things
  scripts ask for now work: saved places, Force powers cast in scenes, Bao-Dur's remote, switching who leads the party,
  surrendering, and more.
- **Fixed:** weapons could float beside people's bodies instead of sitting in their hands.

## 0.9.13 (2026-11-24)

The first 0.9.12 Setups were built before these changes; this version brings them to anyone who installed it then.
Updating from 0.9.12 takes about a minute and keeps the game data; the space suit's walk and the droids' shields need
it built again (Setup: Build it again).

- **Clearer menus.** The character sheet reads at a glance: attributes and saving throws centred with their modifiers,
  experience and alignment on labelled bars, class skills marked, and Force powers with their icons. Equipment slots
  show each item's icon in a slot of its own. The filters are one bar with a count on each, and the security check is
  a cleaner card with its roll, the sum and the result. The journal reads as the original's log: the latest entry, where
  it was written, and the earlier ones under it, with the original's console and mobile controls put as this game's.
  The map fills its page. Doors to another level say where they go ("Go to Peragus Fuel Depot").
- **Fixed:** in the menus, every tab once clicked stayed lit. Map notes are gone: the map shows the level as it is.
- **Fixed on Peragus, as T3:** the welded door in the hangar can be blown open with the sonic charges from the fuel
  depot, as in the original: set one beside it and step back (a mine you fail to set stays in your hands). In the droid
  ambush on the way back, both droids now raise their shields and face the way the scene places them. The Ebon Hawk's
  hull is the right way up wherever it's parked.
- **Fixed on Peragus, in the fuel depot and outside:** HK-50 holds its mining laser in its hand instead of leaving it
  in the air. On the walk outside, space and the asteroid field show instead of black, the space suit walks, runs and
  stands in its own heavy gait, and a Force power no longer takes the suit off (the Force can't be used out there, as
  in the original's restricted walk). The Sith assassins in Kreia's scene fade into sight as they arrive and out of it
  as they leave.

## 0.9.12 (2026-11-23)

- **A Force wheel you choose.** The wheel holds six powers, so a Jedi with dozens still picks from a clear ring. A new
  Powers page (O, or between Character and Party) lists every power you know by side, with its cost and description,
  and the wheel as it looks in play: pick a power to put it on or take it off, and move it round with [ and ]. Passive
  powers work by being known and take no place. Until you choose, the wheel holds your strongest powers.
- **What you wear shows.** Every suit of armour and every weapon in the game can now be seen worn and held, not only
  the ones found on the levels built so far, so armour bought at a store changes how you look. Companions change too:
  Atton, Mira, Visas, Bao-Dur and the Disciple wear the armour you give them, as in the original. Fixed: changing
  armour with a lightsaber in hand left your character standing in the air, out of sight.
- **A better inventory.** Filter by kind (weapons, armor, usable, gear, upgrades, junk) and sort by name, value or
  newest. Items that beat what you're wearing say BETTER, and "Equip better" puts them all on; it only suggests what the
  original's rules would have you wear well (armour you're trained in, and none that would shut off a Jedi's powers).
  Mark items as junk with J, right-click or Y, and sell all your junk at once from a store's Sell tab.
- **Every action on a controller.** Hold L3 for Stealth Mode and R3 to have the party hold or follow (a tap still
  switches character and sends the party at your target). In the inventory, LT and RT change the filter, R3 the sort
  and X equips better gear.
- **People stand on the ground.** With Effects on Enhanced, everyone has a soft shadow on the floor beneath them. It
  follows slopes and stairs, fades as they leave the ground, and goes with them when they're hidden.

## 0.9.11 (2026-11-23)

**Fixed**
- **Screens no longer wash out white.** Glowing screens and displays were drawn lit by the room *and* glowing on top,
  and Peragus's big star-map displays summed to a white sheet over the window. Screens now glow as the original's do,
  never brighter than their own picture.
- **Setup works on SteamOS.** The Steam Deck's own build of KOTOR 2 names its folders in lower case, and Setup stopped at
  the game data stage on the first level of Peragus. Setup now reads the game's folders however they're spelled.
- **Lighting in Enhanced mode:** rooms, props and people without baked light kept no ambient light at all in the largest
  rooms. They keep the level's own light now.

**New**
- **Setup fits your screen.** It opens at a size to suit the display it's on, sharp on a 1440p, 4K or Retina screen,
  and can be resized.
- **Enhanced Force powers.** Lightning forks and crackles over its target; Push, Whirlwind, Wave and Scream bend the air;
  Drain pulls the life back to you; Choke and Fear leave a dark mist; Stasis and Stun a frozen shimmer; buffs keep a
  soft aura while they last.
- **Enhanced ambience.** Steam and gas are soft where they meet walls, and lit by the room on High; sparking cables
  flicker light; a little dust hangs in the air on High.
- **Menus checked** on ultrawide (21:9), 4K and Steam Deck screens.
- **The original's own conversations** that the story starts from the game's shared files now play: the party's
  reactions and Peragus's console readouts among them.

## 0.9.10 (2026-11-20)
- **Skills in play:** the levels' own mines (found with Awareness, disarmed or recovered with Demolitions), mine kits
  you can set, and Stealth Mode.
- **Combat balance:** enemies scale with the party, as KOTOR 2's own rules have them.
- **The party talks:** every companion's own battle cries, pain, low health and more, at the moments the game had them.
- **The world:** a livelier Citadel Station, the original's movies at their moments, and lighting fixed where the
  original's was broken.
- **Mods:** conversations, quests and stores of a mod's own; classic KOTOR 2 Override mods (textures and models); four
  new example mods; the modding wiki online.

## 0.9.9 (2026-11-19)
- **Swoop racing** on Telos: the original's race with its own dashboard, a swoop with engine flames, light trails and a
  deflector, and a lit track.
- **Fixed:** Kreia's wake-up in the morgue, and conversations that waited forever for someone to walk up.
- **The title screen and the Force power wheel** in the newer look.
- **The world:** no more shimmer on distant textures, space backdrops from TSL Backdrop Improvements, and invisible
  objects that scripts rely on kept.

## 0.9.8 (2026-11-19)
- **Influence:** companions think something of you, and follow where you lead.
- **The light and dark side:** companions' own alignment, and the dark side showing on your face.
- **Lightsabers:** colour crystals, lightsaber forms and Force forms.
- **The journal across planets:** grouped by planet, the latest news first, each quest's history kept.
- **Scenes that hold together:** companions' conversations work on every level.

## 0.9.6 (2026-11-18)
- **The Ebon Hawk and Telos:** the story carries on past the Harbinger, to Citadel Station and the planet's surface.
- **Combat as the original's rules have it:** critical hits, combat feats, and real answers for the game's own scripts.
- **How it looks:** shine on metal and glass, daylight on Telos, glowing surfaces, distance fog and surface relief.
- **How people move:** no gliding, weapons drawn, blows landing on the swing, knockdowns, idle fidgets.

## 0.9.5 (2026-11-17)
- **Stores and credits**, and the **galaxy map**.
- **Telos and the Ebon Hawk built**, ready for the next release.
- **More of the original's scripts working**, and fixes for new levels.
- **Setup:** no longer stops at the mods step.

## 0.9.0 (2026-11-17)
- **One look throughout:** the pause menu, game menus, options, loot, mods, load and save, loading, the workbench,
  the conversation log and party selection.
- **Conversations laid out as in the original.**
- **Fixes:** door health, the announcer, the mining droids' grenades, terminal flicker.

## 0.8.1 (2026-11-16)
- **Fixed:** Setup could freeze at the start of the build.
- **Setup:** a Ready page, TSLRCM from anywhere, errors that say how to fix them, a real time estimate, and a note when
  a newer version is out.

## 0.8.0 (2026-11-15)
- **Windows and Steam Deck** (experimental).
- **Faster first install and faster loading.**
- **Enhanced lighting**, room echo, a simpler target marker, and Setup's Recommended tab.

## 0.7.5-demo (2026-11-15)
- **Lightsabers:** full blades again, Enhanced blades keep their colour, and a gentler light from the blade.

## 0.7.4-demo (2026-11-15)
- **A new Setup** in a few short pages: only one download needed, and you can watch it build.

## 0.7.3-demo (2026-11-15)
- **Sharper and smoother on a Mac:** upscaling and anti-aliasing.
- **Characters look at whoever's talking**, rooms echo by their size, and music plays after a fight.

## 0.7.2-demo (2026-11-15)
- **Modding:** a Starter Mod to make your own, a full modding wiki, recipes, and bringing a KOTOR mod over.

## 0.7.1-demo (2026-11-15)
- **A new character creation screen.**
- **Sharper art and more fixes**, built into the game, and five example gameplay mods.
- **Enhanced effects** (first in 0.7.0): glow and tone mapping, lightsabers, blaster bolts, explosions and hits you can
  see. Lock picking is a dice check, and the map fills in as you explore.

## 0.6.1-demo (2026-11-14)
- **Combat pause, companion tactics, loot comparison, the current objective and text size**, each an option.
- **Changed:** on a controller, B now pauses the fight.

## 0.6.0-demo (2026-11-14)
- **Controller support**, quicksave and quickload, combat and conversation logs, camera options and lightsaber trails.

## 0.5.0-demo (2026-11-14)
- **Quick updates**, no unzipping, and a testing guide.

## 0.4.0-demo (2026-11-14)
- **Report a Bug**, a crash notice, and the build number on screen.

## 0.3.0-demo (2026-11-07)
- **The first public demo:** one-click Setup, TSLRCM from GameBanana, a Mods screen with collections and a suggested
  order, and HD textures as optional mods.
