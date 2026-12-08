# Hook enemy_action

<span class="hook-kind modifier">modifier</span> &nbsp; Enemy behaviour

What an enemy does this turn, once it has a target and isn't busy.

## Signature

```gdscript
hook(&"enemy_action", func(value: String, ctx: Dictionary) -> String: ...)
```

**Value:** `String`, "" the game decides; "attack" swing or shoot only; "ability" a power or grenade now if it has one; "wait" half a round; "handled" the mod queued something. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `enemy` | `Node3D` | the enemy |
| `target` | `Node3D` | its target |

## Where the game calls it

KotorEnemyAI._think, after a KotorAI's think

## Notes

A KotorAI (set_ai) that queues an action comes first.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"enemy_action", func(plan: String, ctx: Dictionary) -> String:
		return "attack" if KotorCombat.hit_points(ctx["target"]) < 10 else plan)
```
