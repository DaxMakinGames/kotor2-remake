# Hook faction_points

<span class="hook-kind modifier">modifier</span> &nbsp; Factions, lessons and side jobs

A change in standing with a faction.

## Signature

```gdscript
hook(&"faction_points", func(value: int, ctx: Dictionary) -> int: ...)
```

**Value:** `int`, points, + or -. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `faction` | `String` | its id (republic, czerka, exchange, mandalorians, or a mod's) |
| `why` | `String` | kill, bounty, smuggling, encounter... |

## Where the game calls it

KotorFactions.change

## Notes

Standing runs from -100 to 100. Ranks: Hated, Disliked, Neutral, Liked, Honoured.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"faction_points", func(by: int, ctx: Dictionary) -> int:
		return by * 2 if ctx["faction"] == "exchange" else by)
```
