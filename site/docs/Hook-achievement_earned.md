# Hook achievement_earned

<span class="hook-kind event">event</span> &nbsp; Progress and records

An achievement was earned (kept across games on this computer).

## Signature

```gdscript
on(&"achievement_earned", func(id: String, name: String): ...)
```

| Argument | Type | What |
|---|---|---|
| `id` | `String` | its id |
| `name` | `String` | its name |


## Where the game calls it

KotorAchievements.advance

## Notes

Mods' own (add_achievement) are heard too.

## Example

```gdscript
func _mod_ready() -> void:
	on(&"achievement_earned", func(id: String, _name: String):
		write_log("earned " + id))
```
