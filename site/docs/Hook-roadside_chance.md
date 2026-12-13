# Hook roadside_chance

<span class="hook-kind modifier">modifier</span> &nbsp; Factions, lessons and side jobs

The odds of a random encounter as an area is entered.

## Signature

```gdscript
hook(&"roadside_chance", func(value: float, ctx: Dictionary) -> float: ...)
```

**Value:** `float`, 0 to 1. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `module` | `String` | the area |

## Where the game calls it

KotorRoadside.chance

## Notes

Only asked when one could happen (level 2 on, three areas since the last, events left for the planet).

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"roadside_chance", func(_odds: float, _ctx: Dictionary) -> float:
		return 0.5)
```
