# Hooks

Every hook the game offers, 123 in all. **Modifiers** change a value before the game uses it: every mod that hooked one gets it in load order. **Events** tell every listening mod that something happened. See [Hooks explained](../../guides/hooks.md) for how to use them.

## Game flow

| Hook | Kind | What it's for |
|---|---|---|
| [game_started](game_started.md) | event | A game has begun: a new one, once character creation finishes, or a saved one, once it has finished loading. |
| [level_loaded](level_loaded.md) | event | A level has finished loading and the player is in it. |
| [level_leaving](level_leaving.md) | event | The player is about to leave a level for another one. |
| [heartbeat](heartbeat.md) | event | Every six-second round of play, the original game's own heartbeat. Not during conversations. |
| [paused](paused.md) | event | The pause menu has opened or closed. |
| [run_finished](run_finished.md) | event | The end of what's playable: the demo's end screen, as the story leaves for the Ebon Hawk. |
| [can_load](can_load.md) | modifier | Whether the player may load a save mid-game: the pause menu's Load button, and the game-over screen's Load Checkpoint. |
| [mod_error](mod_error.md) | event | A mod's own scripts had their first error this session. |
| [ng_plus_carry](ng_plus_carry.md) | modifier | What a New Game Plus carries over from the save it starts from. |
| [ng_plus_scale](ng_plus_scale.md) | modifier | Levels enemies gain in New Game Plus. |

## Combat and survival

| Hook | Kind | What it's for |
|---|---|---|
| [attack_bonus](attack_bonus.md) | modifier | The attack bonus for one attack roll, the d20 roll plus this against the target's defense. |
| [defense](defense.md) | modifier | Someone's defense, what an attack roll must reach to hit them. |
| [damage_dealt](damage_dealt.md) | modifier | Damage about to be taken, after resistances. Every kind passes here: blows, shots, grenades, Force powers and scripts. |
| [can_attack](can_attack.md) | modifier | Whether an attack happens at all, asked before the roll. Return false to hold it back. |
| [attack_made](attack_made.md) | event | An attack roll has been made against a creature, and whether it hit. |
| [deflect_chance](deflect_chance.md) | modifier | The chance that a ranged hit is turned aside by its target. |
| [deflected](deflected.md) | event | A bolt was turned aside, with the damage it would have done. |
| [damaged](damaged.md) | event | Someone has taken damage. |
| [died](died.md) | event | A creature has died (not a party member going down). |
| [player_down](player_down.md) | event | The player has fallen. Unless a mod steps in, a companion can come and revive them. |
| [regen_rate](regen_rate.md) | modifier | How fast health comes back out of combat, in points per second. |
| [shield_rate](shield_rate.md) | modifier | How fast the player's shield recharges, in points per second. |
| [heal_amount](heal_amount.md) | modifier | How much a medpac or repair kit heals. |
| [enemy_think](enemy_think.md) | modifier | Seconds between the enemies' decisions: who to fight, where to move, when to throw. |
| [npc_scene](npc_scene.md) | modifier | The scene a creature in a level is made from: a mining droid, a droid, a person, or a mod's own kind. |
| [npc_spawned](npc_spawned.md) | event | A creature has been placed in a level and its model built: anyone but the player and companions. |

## Character and progress

| Hook | Kind | What it's for |
|---|---|---|
| [xp_award](xp_award.md) | modifier | Experience about to be given, for a kill or by the story. |
| [skill](skill.md) | modifier | A character's total in a skill, used everywhere the game checks one: locks, computers, crafting, conversation. |
| [force_cost](force_cost.md) | modifier | What a Force power costs to use. |
| [level_up](level_up.md) | event | Someone has taken a level. |
| [item_added](item_added.md) | event | Items have gone into the party's inventory. |
| [item_removed](item_removed.md) | event | Items have left the party's inventory: used, sold, broken down or taken by a script. |
| [can_equip](can_equip.md) | modifier | Whether someone may put an item on. |
| [crafting_cost](crafting_cost.md) | modifier | The components or chemicals an item takes to make at a workbench or lab station. |
| [swoop_upgrade_cost](swoop_upgrade_cost.md) | modifier | The credits the next level of a swoop upgrade costs. Return a new number to change it. |
| [swoop_upgraded](swoop_upgraded.md) | event | A swoop upgrade was bought at the swoop screen. |

## Story and world

| Hook | Kind | What it's for |
|---|---|---|
| [conversation_started](conversation_started.md) | event | A conversation has begun. |
| [conversation_ended](conversation_ended.md) | event | A conversation has ended, after its last scripts ran. |
| [global_changed](global_changed.md) | event | One of the story's global numbers or booleans has changed. This is how the original scripts record progress. |
| [door_opened](door_opened.md) | event | A door has opened, by anyone or any script. |
| [container_opened](container_opened.md) | event | The player has opened a container: a footlocker, a corpse, a crate. |
| [script_run](script_run.md) | event | One of the original game's scripts is about to run. |
| [journal_updated](journal_updated.md) | event | A quest's entry in the journal changed (a script's AddJournalQuestEntry moved it to another state). |
| [lore_found](lore_found.md) | event | A conversation named a person, place or event from the lore table for the first time; its card is about to show and the journal keeps it. |
| [echo_kind](echo_kind.md) | modifier | What a Force Echo shows: a struggle, a hiding place or a voice. |
| [force_echo](force_echo.md) | event | The player meditated at a Force Echo and saw it; it's spent. |
| [area_discovered](area_discovered.md) | event | An area was entered for the first time. |
| [area_cleared](area_cleared.md) | event | Everything in an area was found. |
| [area_reward](area_reward.md) | modifier | What clearing an area gives. |
| [chronicle_noted](chronicle_noted.md) | event | A choice was kept in the Journal's CHOICES list. |

## Companions and alignment

| Hook | Kind | What it's for |
|---|---|---|
| [influence_change](influence_change.md) | modifier | How much a companion's influence moves when a conversation or script changes it (ModifyInfluence). |
| [influence_changed](influence_changed.md) | event | A companion's influence moved, after it was kept within 0 to 100. The game also says "Influence gained" or "lost" on screen. |
| [alignment_change](alignment_change.md) | modifier | How far an alignment shifts: the player's, or a companion's (their own, or following the player's when influence pulls them). |
| [alignment_changed](alignment_changed.md) | event | An alignment shifted. |
| [dark_stage](dark_stage.md) | modifier | How deep the dark side's marks show on the player's face: 0 for none, 1 to 4 for the four textures heads.2da gives each head (evil, very evil and so on). |
| [tactics_changed](tactics_changed.md) | event | A companion's role or one of its tactics changed (the Character page's role and switches, or the Party page's settings). |

## Stores and minigames

| Hook | Kind | What it's for |
|---|---|---|
| [store_price](store_price.md) | modifier | What an item costs to buy at a store, or what the store pays for it. |
| [store_bought](store_bought.md) | event | The player bought an item. |
| [store_sold](store_sold.md) | event | The player sold an item. |
| [minigame_started](minigame_started.md) | event | A minigame has begun: "turret" (the Ebon Hawk's gun on Peragus), "swoop" (the races on Telos and Nar Shaddaa) or "pazaak" (once the side deck is picked and the first card is dealt). |
| [minigame_finished](minigame_finished.md) | event | A minigame has ended. |
| [store_restock](store_restock.md) | modifier | A store's stock after it restocks. |
| [haggle_roll](haggle_roll.md) | modifier | A haggle's total at a store. |

## Lightsabers and forms

| Hook | Kind | What it's for |
|---|---|---|
| [form_bonus](form_bonus.md) | modifier | One of a form's numbers, as it applies right now: a lightsaber form (Shii-Cho to Juyo) or a Force form (Force Channel to Force Mastery). |
| [form_changed](form_changed.md) | event | Someone took up a form, or let one go. |

## Combat details

| Hook | Kind | What it's for |
|---|---|---|
| [critical_range](critical_range.md) | modifier | A weapon's critical numbers for one attack: how wide its threat range is and what a critical multiplies damage by. |
| [critical_hit](critical_hit.md) | event | A blow was a confirmed critical. |
| [saving_throw](saving_throw.md) | modifier | Someone's Fortitude, Reflex or Will save bonus, whenever a save is rolled. |
| [effect_seconds](effect_seconds.md) | modifier | How long a timed effect lasts: a stun, a poison, a Force power's buff, a slow. |
| [effect_applied](effect_applied.md) | event | An effect landed on someone. |
| [grenade_effect](grenade_effect.md) | modifier | What a grenade does when it goes off, read from its item. |
| [mine_set](mine_set.md) | event | The player set a mine from a kit. |
| [force_throw](force_throw.md) | modifier | How far a Force shove throws someone (Push, Wave, Whirlwind, Throw), with Force physics on. |
| [force_slam](force_slam.md) | event | A thrown body hit something: a wall or crate, the floor below a ledge, or someone it flew into. |
| [guard_answer](guard_answer.md) | modifier | How the leader's own dodge, block or parry answers a blow. |
| [class_signature](class_signature.md) | modifier | A character's class signature. |

## Skills and checks

| Hook | Kind | What it's for |
|---|---|---|
| [skill_check](skill_check.md) | modifier | A skill check outside combat: picking a lock, setting, disarming or recovering a mine, an enemy noticing someone in stealth. |
| [skill_checked](skill_checked.md) | event | A skill check outside combat was made. |
| [dialogue_check](dialogue_check.md) | modifier | Whether a conversation's line or reply is offered: the answer of the script that guards it. |
| [use_minigame](use_minigame.md) | modifier | Whether a lock, terminal or repair is played as a minigame rather than the dice. |

## Enemy behaviour

| Hook | Kind | What it's for |
|---|---|---|
| [enemy_target](enemy_target.md) | modifier | Who an enemy fights, chosen each time it's ready to act. |
| [target_score](target_score.md) | modifier | How much an enemy wants a target: lower is likelier (distance, less a grace for its current target and the wounded, plus a little for crowding). |
| [enemy_action](enemy_action.md) | modifier | What an enemy does this turn, once it has a target and isn't busy. |
| [enemy_power](enemy_power.md) | modifier | The Force power an enemy uses on its target. |
| [squad_role](squad_role.md) | modifier | The role an enemy takes in a squad the first time it acts in a fight. |
| [squad_order](squad_order.md) | event | An enemy in a squad was just told what to do. |

## Party and loot

| Hook | Kind | What it's for |
|---|---|---|
| [companion_target](companion_target.md) | modifier | Who a companion fights. |
| [companion_action](companion_action.md) | modifier | What a companion does this turn. |
| [companion_power](companion_power.md) | modifier | The Force power a companion uses. |
| [can_join_party](can_join_party.md) | modifier | Whether a companion can be picked at party select. |
| [party_changed](party_changed.md) | event | Someone joined or left the party. |
| [container_loot](container_loot.md) | modifier | What's left in a container when it's opened: a crate, a footlocker, a body. |
| [upgrade_fitted](upgrade_fitted.md) | event | An upgrade was fitted to an item at a workbench, or taken out. |
| [item_text](item_text.md) | modifier | An item's description where the inventory, the character's equipment and the workbench show it. |
| [combo](combo.md) | event | A party combo landed: two of the party acted on one enemy within a round, in a fitting pair. |
| [combo_damage](combo_damage.md) | modifier | A party combo's extra damage. |
| [cache_found](cache_found.md) | event | A hidden cache was opened. |
| [cache_loot](cache_loot.md) | modifier | What a hidden cache holds. |
| [order_given](order_given.md) | event | An order was given to the party from the order wheel. |

## Progress and records

| Hook | Kind | What it's for |
|---|---|---|
| [power_cast](power_cast.md) | event | A Force power was used. |
| [bestiary_updated](bestiary_updated.md) | event | An enemy was beaten and counted in the bestiary. |
| [achievement_earned](achievement_earned.md) | event | An achievement was earned (kept across games on this computer). |

## Positioning, mastery and bounties

| Hook | Kind | What it's for |
|---|---|---|
| [position_edge](position_edge.md) | modifier | What flanking, cover or a takedown out of Stealth Mode gives an attack. |
| [mastery_points](mastery_points.md) | modifier | Mastery points an action earns towards a weapon kind or a form. |
| [mastery_rank](mastery_rank.md) | event | A weapon kind or a form reached a new mastery rank. |
| [unique_drop_chance](unique_drop_chance.md) | modifier | The odds named gear turns up. |
| [unique_found](unique_found.md) | event | Named gear was found and given to the party. |
| [bounty_taken](bounty_taken.md) | event | A contract was taken at a bounty board. |
| [bounty_reward](bounty_reward.md) | modifier | What a finished bounty pays. |
| [bounty_done](bounty_done.md) | event | A bounty's last target was beaten. |
| [ambush_chance](ambush_chance.md) | modifier | The odds bounty hunters come as an area is entered. |
| [ambush](ambush.md) | event | Bounty hunters came for the party. |

## Factions, lessons and side jobs

| Hook | Kind | What it's for |
|---|---|---|
| [faction_points](faction_points.md) | modifier | A change in standing with a faction. |
| [faction_changed](faction_changed.md) | event | A faction's rank of you changed. |
| [lesson_mark](lesson_mark.md) | modifier | Marks given toward one of Kreia's lessons. |
| [lesson_learned](lesson_learned.md) | event | One of Kreia's lessons was learned. |
| [smuggling_pay](smuggling_pay.md) | modifier | What a delivered smuggling run pays. |
| [smuggling_search](smuggling_search.md) | modifier | The odds cargo is searched as an area is entered. |
| [smuggling_done](smuggling_done.md) | event | A smuggling run ended. |
| [roadside_chance](roadside_chance.md) | modifier | The odds of a random encounter as an area is entered. |
| [roadside_event](roadside_event.md) | event | A random encounter's choice was made. |
| [sim_score](sim_score.md) | modifier | A combat simulator run's score. |
| [sim_done](sim_done.md) | event | A combat simulator run ended. |
