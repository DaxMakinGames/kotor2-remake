# Hook smuggling_search

<span class="hook-kind modifier">modifier</span> &nbsp; Factions, lessons and side jobs

The odds cargo is searched as an area is entered.

## Signature

```gdscript
hook(&"smuggling_search", func(value: float, ctx: Dictionary) -> float: ...)
```

**Value:** `float`, 0 to 1. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `run` | `Dictionary` | the run |
| `module` | `String` | the area |

## Where the game calls it

KotorSmuggling.search_chance

## Notes

Only asked on Republic ground, away from the boards.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"smuggling_search", func(_odds: float, _ctx: Dictionary) -> float:
		return 0.0)
```
