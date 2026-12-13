# Hook mastery_points

<span class="hook-kind modifier">modifier</span> &nbsp; Positioning, mastery and bounties

Mastery points an action earns towards a weapon kind or a form.

## Signature

```gdscript
hook(&"mastery_points", func(value: int, ctx: Dictionary) -> int: ...)
```

**Value:** `int`, the points (a hit 1, a kill 3, a power cast in a Force form 2); 0 or less earns nothing. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `key` | `String` | the character |
| `track` | `String` | "saber", "melee", "ranged", "unarmed" or "form:<power id>" |

## Where the game calls it

KotorMastery.gain

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"mastery_points", func(points: int, _ctx: Dictionary) -> int:
		return points * 2)
```
