# Hook mod_error

<span class="hook-kind event">event</span> &nbsp; Game flow

A mod's own scripts had their first error this session.

## Signature

```gdscript
on(&"mod_error", func(mod_id: String, text: String): ...)
```

| Argument | Type | What |
|---|---|---|
| `mod_id` | `String` | the mod whose script it was |
| `text` | `String` | the error |


## Where the game calls it

KotorModErrors.note

## Notes

Heard once per mod per session, after the player is told. Every error is kept in KotorModErrors.by_mod (mod id -> its last 20), which the Mods screen and bug reports show.

## Example

```gdscript
func _mod_ready() -> void:
	on(&"mod_error", func(mod_id: String, text: String):
		if mod_id == id:
			write_log("my own error: " + text))
```
