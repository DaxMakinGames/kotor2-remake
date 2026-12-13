# Hook roadside_event

<span class="hook-kind event">event</span> &nbsp; Factions, lessons and side jobs

A random encounter's choice was made.

## Signature

```gdscript
on(&"roadside_event", func(id: String, choice: String): ...)
```

| Argument | Type | What |
|---|---|---|
| `id` | `String` | the event |
| `choice` | `String` | what was chosen |


## Where the game calls it

KotorRoadside.choose

## Notes

KotorRoadside.EVENTS can take new events at a mod's start.

## Example

```gdscript
func _mod_ready() -> void:
	on(&"roadside_event", func(id: String, choice: String):
		write_log("%s: %s" % [id, choice]))
```
