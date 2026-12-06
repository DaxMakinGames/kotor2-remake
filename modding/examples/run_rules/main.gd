extends KotorMod
## Run Rules: two new-game choices, kept with that game's saves.
##   Loot: Fixed (the original's) or Random. A random item is of the same kind and worth half to twice as much; the same
##     container always rolls the same, so loading a save changes nothing. Story items and credits stay as they are.
##   Levelling: experience at 0.5, 1, 1.5 or 2 times.

const LOOT := ["Fixed", "Random"]
const LEVELLING := ["Half (0.5x)", "Normal (1x)", "Faster (1.5x)", "Double (2x)"]
const XP := {"Half (0.5x)": 0.5, "Normal (1x)": 1.0, "Faster (1.5x)": 1.5, "Double (2x)": 2.0}
const WORTH_RANGE := [0.5, 2.0]

var _pools := {}                       # an item kind and worth -> the items that can stand in for it


func _mod_ready() -> void:
	add_new_game_choice(&"loot", "Loot", LOOT, 0,
			"Fixed: what the original put in each container. Random: something else of the same kind and about the same worth, the same each time you open it.")
	add_new_game_choice(&"levelling", "Levelling", LEVELLING, 1, "How much experience everything gives.")
	hook(&"xp_award", func(xp: int, _ctx: Dictionary) -> int:
		return roundi(xp * float(XP.get(String(choice(&"levelling")), 1.0))))
	hook(&"container_loot", func(items: Array, ctx: Dictionary) -> Array:
		if String(choice(&"loot")) != "Random":
			return items
		return items.map(func(it: Variant) -> Variant: return randomized(it, String(ctx.get("key", ""))) if it is Dictionary else it))


## [item] as Random loot has it: another of its kind and about its worth, the same for the same container [key]
func randomized(item: Dictionary, key: String) -> Dictionary:
	var resref := str(item.get("resref", "")).to_lower()
	var rules: Dictionary = Kotor.stats.item_rules(resref)
	var kind := str(rules.get("kind", ""))
	if rules.is_empty() or _story(rules) or Kotor.is_credits(resref) or str(item.get("id", "")).begins_with("mod") \
			or kind in ["Data_Pad", "Credits"] or kind.begins_with("Creature"):
		return item
	var pool := _pool_for(kind, maxf(float(rules.get("cost", 0)), 1.0))
	if pool.is_empty():
		return item
	var pick := str(pool[absi(("%s|%s" % [key, item.get("id", resref)]).hash()) % pool.size()])
	var picked: Dictionary = Kotor.stats.item_rules(pick)
	var out := item.duplicate()
	out["resref"] = pick
	out["name"] = str(picked.get("name", pick))
	out["description"] = str(picked.get("text", ""))
	out["tag"] = str(picked.get("tag", ""))
	return out


func _pool_for(kind: String, worth: float) -> Array:
	var key := "%s|%d" % [kind, roundi(log(worth) * 2.0)]
	if _pools.has(key):
		return _pools[key]
	var out := []
	var all: Dictionary = Kotor.stats.rules().get("items", {})
	for other: Variant in all:
		var r: Dictionary = all[other]
		var cost := float(r.get("cost", 0))
		if str(r.get("kind", "")) == kind and not _story(r) and cost > 0.0 and cost >= worth * WORTH_RANGE[0] and cost <= worth * WORTH_RANGE[1]:
			out.append(str(other))
	out.sort()
	_pools[key] = out
	return out


static func _story(rules: Dictionary) -> bool:
	var plot: Variant = rules.get("plot", false)
	return bool(plot) if plot is bool else str(plot) == "True"
