# New feats, Force powers and classes

The Resources that change the game's rules (`rule_overrides`, `data/rules/README.md`) also make new ones: set `id`
to a number the game doesn't use (9000 and up). Give them an `icon` by texture name and put the picture in the mod's
`textures` folder.

- **A power** (`KotorPowerDef`): its `effects` are a list of `KotorEffectPiece`s, done in order when it's cast: damage
  (with dice, a per-level part, a save that stops or halves it, a damage type), healing, Force healing, stun,
  paralysis, knockdown, slow, speed, poison, regeneration, a shield, or a bonus to attack, defense, damage or saves for
  some seconds, on the target, the caster, enemies near the target, allies near the caster, or the party. `levels`
  says which classes can pick it at which level. For anything else, `on_power(id, fn)` in `main.gd`.
- **A feat** (`KotorFeatDef`): `bonuses` while a character has it: `{"attack": 1, "defense": 2, "saves": 1,
  "awareness": 2, "force_cost": -10}` (a skill by name; force_cost in percent). `classes` says who can pick it or is
  given it, as feat.2da: `{"jgd": [0, -1, 0]}` is "Guardians can pick it".
- **A class** (`KotorClassDef`): `like` a class of the game's (3 Guardian, 4 Consular, 5 Sentinel...) gives it that
  class's feats, powers, class skills and any number you didn't set; it needs its own `feat_column` and `power_column`.
  `starting` offers it at character creation, with `short`, `color`, `abilities` and `icon`.
  `add_prestige_class(who, id)` gives one as a prestige class, as the story does.

`modding/examples/force_lash` has one of each, with no code for what they do.
