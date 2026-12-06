# Adding Items

Mods add items **beside** the game's own. A mod can't take the name of an item the game already has, so nothing is
ever replaced.

```gdscript
func _mod_ready() -> void:
	add_item("mymod_stim", {
		"name": "Battle Stim",
		"text": "A crude stimulant brewed from mining chemicals.",
		"base": 53,               # a row of baseitems.2da: what kind of item it is (53 is Adrenaline, a stim)
		"cost": 120,
		"icon": "icons/battle_stim.png",
		"props": [["Ability", 0, 2]],
	})
	on(&"game_started", func(new_game: bool):
		if new_game: give_item("mymod_stim", 2))
```

- **The resref** (`mymod_stim`) is the item's name in code and saves. Start it with your mod's id so it can't clash
  with another mod's.
- **`base`** decides what the item is and where it can be equipped, from the game's `baseitems.2da` rows (35 Jedi
  Robe, 53 Adrenaline stims, 55 Medical Equipment, and so on). `Kotor.stats.rules()["base_items"]` lists them.
- **`props`** are the game's item properties, `[label, subtype, value]`, using `itempropdef.2da`'s labels. The
  character sheet and combat read them the same way as the game's own items: `Armor`, `AttackBonus`, `Ability`,
  `Skill`, `ImprovedSavingThrowsSpecific` and more.
- **`icon`** is a picture in your mod's folder, 128 × 128 for inventory icons.

Every field is on [Item fields]((Reference-Item-Fields.md).

## Weapons and armour in the Inspector

Weapons and armour have their own kinds of item resource, with everything about them on one Inspector page:

- **KotorWeaponDef**: the item's fields, plus its `model` (a weapon model by name), how it's held (`wield`: one-handed
  melee, two-handed melee, pistol, rifle, heavy repeater, stun baton), its damage dice and item properties.
- **KotorArmorDef**: the item's fields, plus how it looks worn (`body`: the outfit's letter, a to n; `texture`: its
  texture's number) and the defence it gives (`ac`).

Make one with **New Resource → KotorWeaponDef** (or KotorArmorDef), save it in your mod's folder, and add it as any
item: `add_item(load(mod_path("items/my_blade.tres")))` or `add_items_in("items")`.

## Changing one of the game's items

Turn on **Replaces Game Item** and give it the resref of the game's item: yours takes its place everywhere (its name,
text, cost, icon, model, damage, how it's held, how armour looks worn). Mods load in order, so a later mod's version
wins.

To start from the game's own item rather than from nothing, the game's project has every weapon and armour as one of
these: `tools/item_defs.tscn` writes them to `import/kotor/items/`. Copy the one you want into your mod. The project
keeps its own changes the same way, in `res://data/items/`; a mod's version wins over those too.

## Giving items

`give_item(resref, count)` puts an item in the party's inventory with its name and description. Hand out each item
once per game: remember what you've given in [save_data()]((Saving-a-Mods-State.md).

## If the mod is removed

Items a mod added stay in saves by their resref. With the mod off, they have no name or picture. Tell players to take
off a mod's armor before turning the mod off.
