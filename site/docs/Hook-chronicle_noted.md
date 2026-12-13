# Hook chronicle_noted

<span class="hook-kind event">event</span> &nbsp; Story and world

A choice was kept in the Journal's CHOICES list.

## Signature

```gdscript
on(&"chronicle_noted", func(entry: Dictionary): ...)
```

| Argument | Type | What |
|---|---|---|
| `entry` | `Dictionary` | module, speaker, said, marks, order |


## Where the game calls it

KotorChronicle.note

## Notes

A reply is kept when it moves alignment or a companion's influence, the first time it's chosen. KotorChronicle.note(speaker, said, marks) adds a mod's own.

## Example

```gdscript
func _mod_ready() -> void:
	on(&"chronicle_noted", func(entry: Dictionary):
		write_log(entry["said"]))
```
