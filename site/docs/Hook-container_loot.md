# Hook container_loot

<span class="hook-kind modifier">modifier</span> &nbsp; Party and loot

What's left in a container when it's opened: a crate, a footlocker, a body.

## Signature

```gdscript
hook(&"container_loot", func(value: Array, ctx: Dictionary) -> Array: ...)
```

**Value:** `Array`, items, each {"id", "resref", "count"}: id must be unique in the container and the same each time. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `container` | `String` | the container's template |
| `key` | `String` | which container this is in the save |

## Where the game calls it

room_loader._items_left

## Notes

Taking an item records its id, so a mod's added item needs an id that never changes.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"container_loot", func(items: Array, ctx: Dictionary) -> Array:
		if ctx["container"] == "footlker001":
			items.append({"id": "mymod_cells", "resref": "mymod_cell", "count": 2})
		return items)
```
