# Hook lesson_mark

<span class="hook-kind modifier">modifier</span> &nbsp; Factions, lessons and side jobs

Marks given toward one of Kreia's lessons.

## Signature

```gdscript
hook(&"lesson_mark", func(value: int, ctx: Dictionary) -> int: ...)
```

**Value:** `int`, marks. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `lesson` | `String` | mercy, ruthless, cunning, current, bonds, or a mod's |
| `why` | `String` | alignment, power, check, cache, bounty, influence, encounter |

## Where the game calls it

KotorLessons.mark

## Notes

A lesson is learned at eight marks. Up to three are active at once.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"lesson_mark", func(n: int, _ctx: Dictionary) -> int:
		return n * 2)
```
