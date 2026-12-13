# Hook guard_answer

<span class="hook-kind modifier">modifier</span> &nbsp; Combat details

How the leader's own dodge, block or parry answers a blow.

## Signature

```gdscript
hook(&"guard_answer", func(value: String, ctx: Dictionary) -> String: ...)
```

**Value:** `String`, "", dodged, parried, blocked or deflect. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `attacker` | `Node3D` | who swung or shot |
| `victim` | `Node3D` | the leader |

## Where the game calls it

KotorGuard.answer

## Notes

Only with Options → Combat style Modern, and only for the character being played. dodged and parried turn the blow away; blocked lets a share through; deflect turns a bolt off a saber.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"guard_answer", func(answer: String, _ctx: Dictionary) -> String:
		return "" if answer == "parried" else answer)
```
