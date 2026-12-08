# Hook enemy_target

<span class="hook-kind modifier">modifier</span> &nbsp; Enemy behaviour

Who an enemy fights, chosen each time it's ready to act.

## Signature

```gdscript
hook(&"enemy_target", func(value: Node3D, ctx: Dictionary) -> Node3D: ...)
```

**Value:** `Node3D`, the game's choice, or null when it sees no one. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `enemy` | `Node3D` | the enemy |
| `choices` | `Array` | everyone in the party it can see and has noticed |

## Where the game calls it

KotorEnemyAI._think, after a KotorAI's pick_target

## Notes

Return one of choices to fight them, or false to stand down (null, as from any modifier, changes nothing). A target that's down is ignored.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"enemy_target", func(t: Variant, ctx: Dictionary) -> Variant:
		return false if setting(&"peaceful") else t)
```
