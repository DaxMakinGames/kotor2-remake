extends KotorMod
## Self-Preserving Droids: mining droids get a KotorAI of the mod's own (set_template_ai): below a third of their
## health they back off for a few seconds, once, then fight on as the game has them. Assassin droids go for whoever in
## the party has the least health left (the enemy_target hook), as long as they can see them.

const MINING_DROIDS := ["g_droid_mine_02", "g_droid_mine_003", "g_droid_mine_004", "g_droid_mine_005", "g_droid_mine_006"]


class BackOff extends KotorAI:
	func think(enemy: Node3D, target: Node3D) -> bool:
		if enemy.has_meta(&"backed_off") or KotorCombat.hit_points(enemy) * 3 >= KotorCombat.max_hit_points(enemy):
			return false                       # the game's own fighting
		enemy.set_meta(&"backed_off", true)
		flee(enemy, target, 7.0)
		return wait(enemy, 3.0)


func _mod_ready() -> void:
	var ai := BackOff.new()
	for template: String in MINING_DROIDS:
		set_template_ai(template, ai)
	hook(&"enemy_target", func(target: Variant, ctx: Dictionary) -> Variant:
		var enemy: Node3D = ctx["enemy"]
		var inst: Variant = enemy.get_meta("instance", {})
		if not (inst is Dictionary and String(inst.get("resref", "")).begins_with("g_assassindrd")):
			return target
		var weakest: Variant = target
		for who: Variant in ctx["choices"]:
			if weakest == null or KotorCombat.hit_points(who) < KotorCombat.hit_points(weakest):
				weakest = who
		return weakest)
