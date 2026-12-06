# Hook saving_throw

<span class="hook-kind modifier">modifier</span> &nbsp; Combat details

Someone's Fortitude, Reflex or Will save bonus, whenever a save is rolled.

## Signature

```gdscript
hook(&"saving_throw", func(value: int, ctx: Dictionary) -> int: ...)
```

**Value:** `int`, the save bonus, with effects and raises counted. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `who` | `Node3D` | who's saving |
| `which` | `int` | 0 Fortitude, 1 Reflex, 2 Will |

## Where the game calls it

KotorCombat.save_bonus (grenades, stuns, Force powers, scripts' saves)

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"saving_throw", func(bonus: int, ctx: Dictionary) -> int:
		return bonus + 2 if ctx["which"] == 2 and ctx["who"].is_in_group(&"player") else bonus)
```
