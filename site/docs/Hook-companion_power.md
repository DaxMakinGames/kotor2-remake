# Hook companion_power

<span class="hook-kind modifier">modifier</span> &nbsp; Party and loot

The Force power a companion uses.

## Signature

```gdscript
hook(&"companion_power", func(value: int, ctx: Dictionary) -> int: ...)
```

**Value:** `int`, the power's id, or -1 for none. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `member` | `Node3D` | the companion |
| `target` | `Node3D` | who the game would cast it on |
| `powers` | `Array` | the powers they can afford, past what's kept for healing |

## Where the game calls it

KotorPartyAI._use_force

## Notes

A power you pick that needs no target is cast on the companion themselves.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"companion_power", func(p: int, ctx: Dictionary) -> int:
		return p if ctx["powers"].has(p) else -1)
```
