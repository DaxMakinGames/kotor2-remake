# Hook Reference

Every hook the game offers, 80 in all. **Modifiers** change a value before the game uses it: every mod that hooked one gets it in load order. **Events** tell every listening mod that something happened. See [Hooks explained](https://github.com/DaxMakinGames/kotor2-remake/guides/hooks.md) for how to use them.

## Game flow

| Hook | Kind | What it's for |
|---|---|---|
| [game_started]((Hook-game_started.md) | event | A game has begun: a new one, once character creation finishes, or a saved one, once it has finished loading. |
| [level_loaded]((Hook-level_loaded.md) | event | A level has finished loading and the player is in it. |
| [level_leaving]((Hook-level_leaving.md) | event | The player is about to leave a level for another one. |
| [heartbeat]((Hook-heartbeat.md) | event | Every six-second round of play, the original game's own heartbeat. Not during conversations. |
| [paused]((Hook-paused.md) | event | The pause menu has opened or closed. |
| [run_finished]((Hook-run_finished.md) | event | The end of what's playable: the demo's end screen, as the story leaves for the Ebon Hawk. |
| [can_load]((Hook-can_load.md) | modifier | Whether the player may load a save mid-game: the pause menu's Load button, and the game-over screen's Load Checkpoint. |

## Combat and survival

| Hook | Kind | What it's for |
|---|---|---|
| [attack_bonus]((Hook-attack_bonus.md) | modifier | The attack bonus for one attack roll, the d20 roll plus this against the target's defense. |
| [defense]((Hook-defense.md) | modifier | Someone's defense, what an attack roll must reach to hit them. |
| [damage_dealt]((Hook-damage_dealt.md) | modifier | Damage about to be taken, after resistances. Every kind passes here: blows, shots, grenades, Force powers and scripts. |
| [can_attack]((Hook-can_attack.md) | modifier | Whether an attack happens at all, asked before the roll. Return false to hold it back. |
| [attack_made]((Hook-attack_made.md) | event | An attack roll has been made against a creature, and whether it hit. |
| [deflect_chance]((Hook-deflect_chance.md) | modifier | The chance that a ranged hit is turned aside by its target. |
| [deflected]((Hook-deflected.md) | event | A bolt was turned aside, with the damage it would have done. |
| [damaged]((Hook-damaged.md) | event | Someone has taken damage. |
| [died]((Hook-died.md) | event | A creature has died (not a party member going down). |
| [player_down]((Hook-player_down.md) | event | The player has fallen. Unless a mod steps in, a companion can come and revive them. |
| [regen_rate]((Hook-regen_rate.md) | modifier | How fast health comes back out of combat, in points per second. |
| [shield_rate]((Hook-shield_rate.md) | modifier | How fast the player's shield recharges, in points per second. |
| [heal_amount]((Hook-heal_amount.md) | modifier | How much a medpac or repair kit heals. |
| [enemy_think]((Hook-enemy_think.md) | modifier | Seconds between the enemies' decisions: who to fight, where to move, when to throw. |
| [npc_scene]((Hook-npc_scene.md) | modifier | The scene a creature in a level is made from: a mining droid, a droid, a person, or a mod's own kind. |
| [npc_spawned]((Hook-npc_spawned.md) | event | A creature has been placed in a level and its model built: anyone but the player and companions. |

## Character and progress

| Hook | Kind | What it's for |
|---|---|---|
| [xp_award]((Hook-xp_award.md) | modifier | Experience about to be given, for a kill or by the story. |
| [skill]((Hook-skill.md) | modifier | A character's total in a skill, used everywhere the game checks one: locks, computers, crafting, conversation. |
| [force_cost]((Hook-force_cost.md) | modifier | What a Force power costs to use. |
| [level_up]((Hook-level_up.md) | event | Someone has taken a level. |
| [item_added]((Hook-item_added.md) | event | Items have gone into the party's inventory. |
| [item_removed]((Hook-item_removed.md) | event | Items have left the party's inventory: used, sold, broken down or taken by a script. |
| [can_equip]((Hook-can_equip.md) | modifier | Whether someone may put an item on. |
| [crafting_cost]((Hook-crafting_cost.md) | modifier | The components or chemicals an item takes to make at a workbench or lab station. |

## Story and world

| Hook | Kind | What it's for |
|---|---|---|
| [conversation_started]((Hook-conversation_started.md) | event | A conversation has begun. |
| [conversation_ended]((Hook-conversation_ended.md) | event | A conversation has ended, after its last scripts ran. |
| [global_changed]((Hook-global_changed.md) | event | One of the story's global numbers or booleans has changed. This is how the original scripts record progress. |
| [door_opened]((Hook-door_opened.md) | event | A door has opened, by anyone or any script. |
| [container_opened]((Hook-container_opened.md) | event | The player has opened a container: a footlocker, a corpse, a crate. |
| [script_run]((Hook-script_run.md) | event | One of the original game's scripts is about to run. |
| [journal_updated]((Hook-journal_updated.md) | event | A quest's entry in the journal changed (a script's AddJournalQuestEntry moved it to another state). |

## Companions and alignment

| Hook | Kind | What it's for |
|---|---|---|
| [influence_change]((Hook-influence_change.md) | modifier | How much a companion's influence moves when a conversation or script changes it (ModifyInfluence). |
| [influence_changed]((Hook-influence_changed.md) | event | A companion's influence moved, after it was kept within 0 to 100. The game also says "Influence gained" or "lost" on screen. |
| [alignment_change]((Hook-alignment_change.md) | modifier | How far an alignment shifts: the player's, or a companion's (their own, or following the player's when influence pulls them). |
| [alignment_changed]((Hook-alignment_changed.md) | event | An alignment shifted. |
| [dark_stage]((Hook-dark_stage.md) | modifier | How deep the dark side's marks show on the player's face: 0 for none, 1 to 4 for the four textures heads.2da gives each head (evil, very evil and so on). |

## Stores and minigames

| Hook | Kind | What it's for |
|---|---|---|
| [store_price]((Hook-store_price.md) | modifier | What an item costs to buy at a store, or what the store pays for it. |
| [store_bought]((Hook-store_bought.md) | event | The player bought an item. |
| [store_sold]((Hook-store_sold.md) | event | The player sold an item. |
| [minigame_started]((Hook-minigame_started.md) | event | A minigame has begun: "turret" (the Ebon Hawk's gun on Peragus), "swoop" (the races on Telos and Nar Shaddaa) or "pazaak" (once the side deck is picked and the first card is dealt). |
| [minigame_finished]((Hook-minigame_finished.md) | event | A minigame has ended. |

## Lightsabers and forms

| Hook | Kind | What it's for |
|---|---|---|
| [form_bonus]((Hook-form_bonus.md) | modifier | One of a form's numbers, as it applies right now: a lightsaber form (Shii-Cho to Juyo) or a Force form (Force Channel to Force Mastery). |
| [form_changed]((Hook-form_changed.md) | event | Someone took up a form, or let one go. |

## Combat details

| Hook | Kind | What it's for |
|---|---|---|
| [critical_range]((Hook-critical_range.md) | modifier | A weapon's critical numbers for one attack: how wide its threat range is and what a critical multiplies damage by. |
| [critical_hit]((Hook-critical_hit.md) | event | A blow was a confirmed critical. |
| [saving_throw]((Hook-saving_throw.md) | modifier | Someone's Fortitude, Reflex or Will save bonus, whenever a save is rolled. |
| [effect_seconds]((Hook-effect_seconds.md) | modifier | How long a timed effect lasts: a stun, a poison, a Force power's buff, a slow. |
| [effect_applied]((Hook-effect_applied.md) | event | An effect landed on someone. |
| [grenade_effect]((Hook-grenade_effect.md) | modifier | What a grenade does when it goes off, read from its item. |
| [mine_set]((Hook-mine_set.md) | event | The player set a mine from a kit. |

## Skills and checks

| Hook | Kind | What it's for |
|---|---|---|
| [skill_check]((Hook-skill_check.md) | modifier | A skill check outside combat: picking a lock, setting, disarming or recovering a mine, an enemy noticing someone in stealth. |
| [skill_checked]((Hook-skill_checked.md) | event | A skill check outside combat was made. |
| [dialogue_check]((Hook-dialogue_check.md) | modifier | Whether a conversation's line or reply is offered: the answer of the script that guards it. |
| [use_minigame]((Hook-use_minigame.md) | modifier | Whether a lock, terminal or repair is played as a minigame rather than the dice. |

## Enemy AI

| Hook | Kind | What it's for |
|---|---|---|
| [enemy_target]((Hook-enemy_target.md) | modifier | Who an enemy fights, chosen each time it's ready to act. |
| [target_score]((Hook-target_score.md) | modifier | How much an enemy wants a target: lower is likelier (distance, less a grace for its current target and the wounded, plus a little for crowding). |
| [enemy_action]((Hook-enemy_action.md) | modifier | What an enemy does this turn, once it has a target and isn't busy. |
| [enemy_power]((Hook-enemy_power.md) | modifier | The Force power an enemy uses on its target. |

## Party and loot

| Hook | Kind | What it's for |
|---|---|---|
| [companion_target]((Hook-companion_target.md) | modifier | Who a companion fights. |
| [companion_action]((Hook-companion_action.md) | modifier | What a companion does this turn. |
| [companion_power]((Hook-companion_power.md) | modifier | The Force power a companion uses. |
| [can_join_party]((Hook-can_join_party.md) | modifier | Whether a companion can be picked at party select. |
| [party_changed]((Hook-party_changed.md) | event | Someone joined or left the party. |
| [container_loot]((Hook-container_loot.md) | modifier | What's left in a container when it's opened: a crate, a footlocker, a body. |
| [upgrade_fitted]((Hook-upgrade_fitted.md) | event | An upgrade was fitted to an item at a workbench, or taken out. |
| [item_text]((Hook-item_text.md) | modifier | An item's description where the inventory, the character's equipment and the workbench show it. |
| [combo]((Hook-combo.md) | event | A party combo landed: two of the party acted on one enemy within a round, in a fitting pair. |
| [combo_damage]((Hook-combo_damage.md) | modifier | A party combo's extra damage. |
| [cache_found]((Hook-cache_found.md) | event | A hidden cache was opened. |
| [cache_loot]((Hook-cache_loot.md) | modifier | What a hidden cache holds. |

## Progress and records

| Hook | Kind | What it's for |
|---|---|---|
| [power_cast]((Hook-power_cast.md) | event | A Force power was used. |
| [bestiary_updated]((Hook-bestiary_updated.md) | event | An enemy was beaten and counted in the bestiary. |
| [achievement_earned]((Hook-achievement_earned.md) | event | An achievement was earned (kept across games on this computer). |
