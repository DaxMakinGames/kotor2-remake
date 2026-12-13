# Hook lesson_learned

<span class="hook-kind event">event</span> &nbsp; Factions, lessons and side jobs

One of Kreia's lessons was learned.

## Signature

```gdscript
on(&"lesson_learned", func(id: String): ...)
```

| Argument | Type | What |
|---|---|---|
| `id` | `String` | the lesson |


## Where the game calls it

KotorLessons.learn

## Example

```gdscript
func _mod_ready() -> void:
	on(&"lesson_learned", func(id: String):
		write_log("learned " + id))
```
