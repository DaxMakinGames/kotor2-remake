# New for Modders

43 hooks are new in 1.0.0 (since 0.9.27). Each links to its page: what it's given, what it returns, where the game calls it and an example.

## Game flow

| Hook | Kind | What |
|---|---|---|
| [mod_error](Hook-mod_error.md) | event | A mod's own scripts had their first error this session. |
| [ng_plus_carry](Hook-ng_plus_carry.md) | modifier | What a New Game Plus carries over from the save it starts from. |
| [ng_plus_scale](Hook-ng_plus_scale.md) | modifier | Levels enemies gain in New Game Plus. |

## Character and progress

| Hook | Kind | What |
|---|---|---|
| [swoop_upgrade_cost](Hook-swoop_upgrade_cost.md) | modifier | The credits the next level of a swoop upgrade costs. Return a new number to change it. |
| [swoop_upgraded](Hook-swoop_upgraded.md) | event | A swoop upgrade was bought at the swoop screen. |

## Story and world

| Hook | Kind | What |
|---|---|---|
| [lore_found](Hook-lore_found.md) | event | A conversation named a person, place or event from the lore table for the first time; its card is about to show and the journal keeps it. |
| [echo_kind](Hook-echo_kind.md) | modifier | What a Force Echo shows: a struggle, a hiding place or a voice. |
| [force_echo](Hook-force_echo.md) | event | The player meditated at a Force Echo and saw it; it's spent. |
| [area_discovered](Hook-area_discovered.md) | event | An area was entered for the first time. |
| [area_cleared](Hook-area_cleared.md) | event | Everything in an area was found. |
| [area_reward](Hook-area_reward.md) | modifier | What clearing an area gives. |
| [chronicle_noted](Hook-chronicle_noted.md) | event | A choice was kept in the Journal's CHOICES list. |

## Companions and alignment

| Hook | Kind | What |
|---|---|---|
| [tactics_changed](Hook-tactics_changed.md) | event | A companion's role or one of its tactics changed (the Character page's role and switches, or the Party page's settings). |

## Stores and minigames

| Hook | Kind | What |
|---|---|---|
| [store_restock](Hook-store_restock.md) | modifier | A store's stock after it restocks. |
| [haggle_roll](Hook-haggle_roll.md) | modifier | A haggle's total at a store. |

## Combat details

| Hook | Kind | What |
|---|---|---|
| [force_throw](Hook-force_throw.md) | modifier | How far a Force shove throws someone (Push, Wave, Whirlwind, Throw), with Force physics on. |
| [force_slam](Hook-force_slam.md) | event | A thrown body hit something: a wall or crate, the floor below a ledge, or someone it flew into. |
| [guard_answer](Hook-guard_answer.md) | modifier | How the leader's own dodge, block or parry answers a blow. |
| [class_signature](Hook-class_signature.md) | modifier | A character's class signature. |

## Enemy behaviour

| Hook | Kind | What |
|---|---|---|
| [squad_role](Hook-squad_role.md) | modifier | The role an enemy takes in a squad the first time it acts in a fight. |
| [squad_order](Hook-squad_order.md) | event | An enemy in a squad was just told what to do. |

## Party and loot

| Hook | Kind | What |
|---|---|---|
| [order_given](Hook-order_given.md) | event | An order was given to the party from the order wheel. |

## Positioning, mastery and bounties

| Hook | Kind | What |
|---|---|---|
| [position_edge](Hook-position_edge.md) | modifier | What flanking, cover or a takedown out of Stealth Mode gives an attack. |
| [mastery_points](Hook-mastery_points.md) | modifier | Mastery points an action earns towards a weapon kind or a form. |
| [mastery_rank](Hook-mastery_rank.md) | event | A weapon kind or a form reached a new mastery rank. |
| [unique_drop_chance](Hook-unique_drop_chance.md) | modifier | The odds named gear turns up. |
| [unique_found](Hook-unique_found.md) | event | Named gear was found and given to the party. |
| [bounty_taken](Hook-bounty_taken.md) | event | A contract was taken at a bounty board. |
| [bounty_reward](Hook-bounty_reward.md) | modifier | What a finished bounty pays. |
| [bounty_done](Hook-bounty_done.md) | event | A bounty's last target was beaten. |
| [ambush_chance](Hook-ambush_chance.md) | modifier | The odds bounty hunters come as an area is entered. |
| [ambush](Hook-ambush.md) | event | Bounty hunters came for the party. |

## Factions, lessons and side jobs

| Hook | Kind | What |
|---|---|---|
| [faction_points](Hook-faction_points.md) | modifier | A change in standing with a faction. |
| [faction_changed](Hook-faction_changed.md) | event | A faction's rank of you changed. |
| [lesson_mark](Hook-lesson_mark.md) | modifier | Marks given toward one of Kreia's lessons. |
| [lesson_learned](Hook-lesson_learned.md) | event | One of Kreia's lessons was learned. |
| [smuggling_pay](Hook-smuggling_pay.md) | modifier | What a delivered smuggling run pays. |
| [smuggling_search](Hook-smuggling_search.md) | modifier | The odds cargo is searched as an area is entered. |
| [smuggling_done](Hook-smuggling_done.md) | event | A smuggling run ended. |
| [roadside_chance](Hook-roadside_chance.md) | modifier | The odds of a random encounter as an area is entered. |
| [roadside_event](Hook-roadside_event.md) | event | A random encounter's choice was made. |
| [sim_score](Hook-sim_score.md) | modifier | A combat simulator run's score. |
| [sim_done](Hook-sim_done.md) | event | A combat simulator run ended. |
