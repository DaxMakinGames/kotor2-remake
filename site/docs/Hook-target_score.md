# Hook target_score

<span class="hook-kind modifier">modifier</span> &nbsp; Enemy behaviour

How much an enemy wants a target: lower is likelier (distance, less a grace for its current target and the wounded, plus a little for crowding).

## Signature

```gdscript
hook(&"target_score", func(value: float, ctx: Dictionary) -> float: ...)
```

**Value:** `float`, the score. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `enemy` | `Node3D` | the enemy |
| `target` | `Node3D` | the party member scored |

## Where the game calls it

KotorEnemyAI.target_score

## Notes

Called often: keep it quick.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"target_score", func(s: float, ctx: Dictionary) -> float:
		return s - 5.0 if ctx["target"].is_in_group(&"player") else s)
```
