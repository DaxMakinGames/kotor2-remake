# Hook enemy_power

<span class="hook-kind modifier">modifier</span> &nbsp; Enemy behaviour

The Force power an enemy uses on its target.

## Signature

```gdscript
hook(&"enemy_power", func(value: int, ctx: Dictionary) -> int: ...)
```

**Value:** `int`, the power's id, or -1 for none. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `enemy` | `Node3D` | the enemy |
| `target` | `Node3D` | its target |
| `powers` | `Array` | the powers it can use now |

## Where the game calls it

KotorEnemyAI.cast_something, after a KotorAI's pick_power

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"enemy_power", func(p: int, ctx: Dictionary) -> int:
		return -1 if ctx["target"].is_in_group(&"player") and setting(&"gentle") else p)
```
