# Hook ambush_chance

<span class="hook-kind modifier">modifier</span> &nbsp; Positioning, mastery and bounties

The odds bounty hunters come as an area is entered.

## Signature

```gdscript
hook(&"ambush_chance", func(value: float, ctx: Dictionary) -> float: ...)
```

**Value:** `float`, 0 to 1. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `module` | `String` | the area |

## Where the game calls it

KotorHunters.chance

## Notes

Only asked when an ambush could happen at all (level 5 on, four areas since the last, not Peragus, the Harbinger, the Ebon Hawk or a bounty board's area).

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"ambush_chance", func(_odds: float, _ctx: Dictionary) -> float:
		return 0.0)
```
