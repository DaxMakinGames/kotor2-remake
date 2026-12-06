# Hook skill_check

<span class="hook-kind modifier">modifier</span> &nbsp; Skills and checks

A skill check outside combat: picking a lock, setting, disarming or recovering a mine, an enemy noticing someone in stealth.

## Signature

```gdscript
hook(&"skill_check", func(value: int, ctx: Dictionary) -> int: ...)
```

**Value:** `int`, the total: the d20 roll (or 20, taking time) and the bonuses. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `who` | `Node` | who's trying |
| `skill` | `String` | "security", "demolitions", "awareness" |
| `dc` | `int` | what it must reach |
| `what` | `String` | "lock", "set_mine", "disarm_mine", "recover_mine", "notice" |

## Where the game calls it

KotorStats.lock_roll, KotorTraps, KotorStealth.noticed_by

## Notes

Conversation skill checks read the skill itself: change those with the skill modifier.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"skill_check", func(total: int, ctx: Dictionary) -> int:
		return total + 5 if ctx["what"] == "lock" else total)
```
