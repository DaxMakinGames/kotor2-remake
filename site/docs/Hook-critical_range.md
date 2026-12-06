# Hook critical_range

<span class="hook-kind modifier">modifier</span> &nbsp; Combat details

A weapon's critical numbers for one attack: how wide its threat range is and what a critical multiplies damage by.

## Signature

```gdscript
hook(&"critical_range", func(value: Array, ctx: Dictionary) -> Array: ...)
```

**Value:** `Array`, [threat, multiplier]: threat 1 is a natural 20, 2 is 19-20, and so on (0: never a critical); multiplier x2, x3.... Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `attacker` | `Node3D` | who's attacking |
| `target` | `Node3D` | who they're attacking |

## Where the game calls it

KotorCombat.resolve, after Critical Strike and the forms

## Notes

A critical still needs a second roll that hits to be confirmed.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"critical_range", func(crit: Array, ctx: Dictionary) -> Array:
		return [crit[0] + 1, crit[1]] if ctx["attacker"].is_in_group(&"player") else crit)
```
