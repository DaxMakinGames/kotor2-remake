# Enemy behaviour

A `KotorAI` is a mod's own way to fight: override `pick_target`, `think` (queue an action with `attack`, `move_to`,
`flee`, `cast`, `wait` and return true) or `pick_power`; anything not overridden stays the game's. Give it to one
creature with `set_ai(creature, ai)`, or to every one made from a template with `set_template_ai(resref, ai)`. Without
a class of your own, the hooks `enemy_target`, `target_score`, `enemy_action` and `enemy_power` change the game's
choices, and `companion_target`, `companion_action` and `companion_power` the party's. `modding/examples/self_preserving_droids`.
