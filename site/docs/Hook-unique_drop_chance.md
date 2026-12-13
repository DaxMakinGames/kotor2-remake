# Hook unique_drop_chance

<span class="hook-kind modifier">modifier</span> &nbsp; Positioning, mastery and bounties

The odds named gear turns up.

## Signature

```gdscript
hook(&"unique_drop_chance", func(value: float, ctx: Dictionary) -> float: ...)
```

**Value:** `float`, 0 to 1. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `source` | `String` | "enemy" or "cache" |

## Where the game calls it

KotorUniques.roll

## Notes

Each named item turns up once a game. A bounty hunter leader's odds come through here too, as "enemy".

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"unique_drop_chance", func(odds: float, _ctx: Dictionary) -> float:
		return odds * 2.0)
```
