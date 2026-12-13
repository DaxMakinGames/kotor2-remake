# Hook bounty_reward

<span class="hook-kind modifier">modifier</span> &nbsp; Positioning, mastery and bounties

What a finished bounty pays.

## Signature

```gdscript
hook(&"bounty_reward", func(value: Array, ctx: Dictionary) -> Array: ...)
```

**Value:** `Array`, [credits, parts]. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `contract` | `Dictionary` | the contract |

## Where the game calls it

KotorBounties.beaten

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"bounty_reward", func(pay: Array, _ctx: Dictionary) -> Array:
		pay[0] = int(pay[0]) * 2
		return pay)
```
