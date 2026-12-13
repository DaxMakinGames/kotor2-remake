# Hook smuggling_pay

<span class="hook-kind modifier">modifier</span> &nbsp; Factions, lessons and side jobs

What a delivered smuggling run pays.

## Signature

```gdscript
hook(&"smuggling_pay", func(value: int, ctx: Dictionary) -> int: ...)
```

**Value:** `int`, credits. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `run` | `Dictionary` | the run: id, from, to, goods, pay |

## Where the game calls it

KotorSmuggling.deliver_at

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"smuggling_pay", func(pay: int, _ctx: Dictionary) -> int:
		return pay + 100)
```
