# Hook area_reward

<span class="hook-kind modifier">modifier</span> &nbsp; Story and world

What clearing an area gives.

## Signature

```gdscript
hook(&"area_reward", func(value: Array, ctx: Dictionary) -> Array: ...)
```

**Value:** `Array`, [credits, parts]. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `module` | `String` | the area |

## Where the game calls it

KotorAreas.check

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"area_reward", func(pay: Array, _ctx: Dictionary) -> Array:
		return [pay[0] * 2, pay[1]])
```
