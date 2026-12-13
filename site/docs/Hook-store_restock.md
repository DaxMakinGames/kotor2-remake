# Hook store_restock

<span class="hook-kind modifier">modifier</span> &nbsp; Stores and minigames

A store's stock after it restocks.

## Signature

```gdscript
hook(&"store_restock", func(value: Array, ctx: Dictionary) -> Array: ...)
```

**Value:** `Array`, the resrefs it has to sell. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `store` | `String` | the store's tag |

## Where the game calls it

KotorStores.visit

## Notes

A store restocks when you come back eight areas after its last restock; by default the things used up (medpacs, stims, grenades) come back.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"store_restock", func(stock: Array, _ctx: Dictionary) -> Array:
		stock.append("g_i_medeqpmnt01")
		return stock)
```
