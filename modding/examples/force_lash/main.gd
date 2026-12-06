extends KotorMod
## Force Lash: the power, feat and class are Resources in rule_overrides/ (made in the Inspector); their icons are in
## textures/, named as the Resources' "icon" says. What Static Lash does is its two effect pieces; on_power adds the
## one thing pieces can't: a line in the combat log.


func _mod_ready() -> void:
	on_power(9001, func(caster: Node3D, target: Node3D) -> void:
		if target != null and (caster == Kotor._player() or Kotor.party.has(caster)):
			var said := "Static Lash cracks across %s" % KotorCombat.display_name(target)
			KotorCombat.log_line(said, said, "damage"))
