# Hook ng_plus_carry

<span class="hook-kind modifier">modifier</span> &nbsp; Game flow

What a New Game Plus carries over from the save it starts from.

## Signature

```gdscript
hook(&"ng_plus_carry", func(value: Dictionary, ctx: Dictionary) -> Dictionary: ...)
```

**Value:** `Dictionary`, Kotor's fields by name (player_level, inventory, credits...) and ng_plus. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `from` | `Dictionary` | the save's whole state |

## Where the game calls it

KotorNewGamePlus.carry

## Notes

Story items are already left out of the inventory.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"ng_plus_carry", func(carried: Dictionary, _ctx: Dictionary) -> Dictionary:
		carried["credits"] = 0
		return carried)
```
