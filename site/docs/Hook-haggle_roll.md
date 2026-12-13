# Hook haggle_roll

<span class="hook-kind modifier">modifier</span> &nbsp; Stores and minigames

A haggle's total at a store.

## Signature

```gdscript
hook(&"haggle_roll", func(value: int, ctx: Dictionary) -> int: ...)
```

**Value:** `int`, d20 + Persuade + Charisma's modifier. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `store` | `String` | the store's tag |
| `dc` | `int` | what it has to reach |

## Where the game calls it

KotorStores.haggle

## Notes

Once per restock. Won, prices are 10% better both ways until the store restocks.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"haggle_roll", func(total: int, _ctx: Dictionary) -> int:
		return total + 5)
```
