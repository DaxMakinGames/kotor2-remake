# Hook faction_changed

<span class="hook-kind event">event</span> &nbsp; Factions, lessons and side jobs

A faction's rank of you changed.

## Signature

```gdscript
on(&"faction_changed", func(faction: String, points: int, rank: String): ...)
```

| Argument | Type | What |
|---|---|---|
| `faction` | `String` | its id |
| `points` | `int` | its points now |
| `rank` | `String` | Hated, Disliked, Neutral, Liked or Honoured |


## Where the game calls it

KotorFactions.change

## Notes

Heard only when the rank changes, not on every point.

## Example

```gdscript
func _mod_ready() -> void:
	on(&"faction_changed", func(faction: String, _points: int, rank: String):
		write_log("%s: %s" % [faction, rank]))
```
