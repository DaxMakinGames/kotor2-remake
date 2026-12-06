# Hook cache_loot

<span class="hook-kind modifier">modifier</span> &nbsp; Party and loot

What a hidden cache holds.

## Signature

```gdscript
hook(&"cache_loot", func(value: Array, ctx: Dictionary) -> Array: ...)
```

**Value:** `Array`, items, each {"resref", "count"}. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `module` | `String` | the area |
| `index` | `int` | which cache |

## Where the game calls it

KotorCaches.contents

## Notes

The same cache holds the same each game unless your hook changes that.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"cache_loot", func(items: Array, _ctx: Dictionary) -> Array:
		items.append({"resref": "g_i_medeqpmnt02", "count": 1})
		return items)
```
