# Hook companion_target

<span class="hook-kind modifier">modifier</span> &nbsp; Party and loot

Who a companion fights.

## Signature

```gdscript
hook(&"companion_target", func(value: Node3D, ctx: Dictionary) -> Node3D: ...)
```

**Value:** `Node3D`, the game's choice (its focus, the leader's target, the nearest), or null. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `member` | `Node3D` | the companion |
| `leader` | `Node3D` | who they follow |

## Where the game calls it

KotorPartyAI._think

## Notes

Return someone else to fight them, or false to hold off (null changes nothing).

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"companion_target", func(t: Variant, ctx: Dictionary) -> Variant:
		return t if t == null or t.global_position.distance_to(ctx["leader"].global_position) < 10.0 else false)
```
