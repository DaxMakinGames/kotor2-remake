# Hook combo_damage

<span class="hook-kind modifier">modifier</span> &nbsp; Party and loot

A party combo's extra damage.

## Signature

```gdscript
hook(&"combo_damage", func(value: int, ctx: Dictionary) -> int: ...)
```

**Value:** `int`, the extra (0 for Blade Dance, which lowers Defense instead). Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `id` | `String` | the combo |
| `first` | `Node3D` |  |
| `second` | `Node3D` | who deals it |
| `target` | `Node3D` | the enemy |

## Where the game calls it

KotorCombos.land

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"combo_damage", func(extra: int, _ctx: Dictionary) -> int:
		return extra * 2)
```
