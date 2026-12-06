extends KotorMod
## Scavenger: needs Power Cells ("requires" in mod.json: turning Scavenger on turns Power Cells on, and it loads after).
## container_loot adds a cell to one container in three (the same ones each game: its id is fixed per container),
## skill_check gives +2 on Security and Demolitions, item_text adds a line to blasters' descriptions.

const CELL := "power_cell"            # Power Cells' item


func _mod_ready() -> void:
	hook(&"container_loot", func(items: Array, ctx: Dictionary) -> Array:
		var key := String(ctx["key"])
		if absi(key.hash()) % 3 == 0:
			items.append({"id": "scavenger_cell_" + key.md5_text().left(8), "resref": CELL, "count": 1})
		return items)
	hook(&"skill_check", func(total: int, ctx: Dictionary) -> int:
		return total + 2 if ctx["skill"] in ["security", "demolitions"] else total)
	hook(&"item_text", func(text: String, ctx: Dictionary) -> String:
		return text + "\n\nScavenger: runs on power cells." if String(ctx["resref"]).begins_with("g_w_blstr") else text)
