# Hook force_throw

<span class="hook-kind modifier">modifier</span> &nbsp; Combat details

How far a Force shove throws someone (Push, Wave, Whirlwind, Throw), with Force physics on.

## Signature

```gdscript
hook(&"force_throw", func(value: float, ctx: Dictionary) -> float: ...)
```

**Value:** `float`, metres: 3.2 for a full throw, about 1.1 for someone carried along by another. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `target` | `Node3D` | who's thrown |
| `caster` | `Node3D` | who shoved them |

## Where the game calls it

KotorForcePhysics.throw

## Notes

Asked before the throw is planned: a wall in the way still stops it short, and a ledge still drops them. Off when Options → Gameplay → Force physics is off (the original's 1.6 m slide then).

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"force_throw", func(metres: float, ctx: Dictionary) -> float:
		return metres * 1.5 if ctx["caster"].is_in_group(&"player") else metres)
```
