# Hook companion_action

<span class="hook-kind modifier">modifier</span> &nbsp; Party and loot

What a companion does this turn.

## Signature

```gdscript
hook(&"companion_action", func(value: String, ctx: Dictionary) -> String: ...)
```

**Value:** `String`, "" the game decides; "attack" no powers or grenades; "wait"; "handled" the mod queued something. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `member` | `Node3D` | the companion |
| `target` | `Node3D` | their target |

## Where the game calls it

KotorPartyAI._think

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"companion_action", func(plan: String, _ctx: Dictionary) -> String:
		return "attack" if setting(&"no_grenades") else plan)
```
