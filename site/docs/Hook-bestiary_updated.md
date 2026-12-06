# Hook bestiary_updated

<span class="hook-kind event">event</span> &nbsp; Progress and records

An enemy was beaten and counted in the bestiary.

## Signature

```gdscript
on(&"bestiary_updated", func(kind: String, count: int): ...)
```

| Argument | Type | What |
|---|---|---|
| `kind` | `String` | its kind's name |
| `count` | `int` | how many of that kind have been beaten this game |


## Where the game calls it

KotorRecords.note_kill

## Example

```gdscript
func _mod_ready() -> void:
	on(&"bestiary_updated", func(kind: String, count: int):
		if count == 100:
			give_item("g_i_credits015"))
```
