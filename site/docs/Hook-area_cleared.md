# Hook area_cleared

<span class="hook-kind event">event</span> &nbsp; Story and world

Everything in an area was found.

## Signature

```gdscript
on(&"area_cleared", func(module: String): ...)
```

| Argument | Type | What |
|---|---|---|
| `module` | `String` | the area |


## Where the game calls it

KotorAreas.check

## Notes

Containers with something in them, hidden caches and Force Echoes; once per area.

## Example

```gdscript
func _mod_ready() -> void:
	on(&"area_cleared", func(module: String):
		write_log("cleared " + module))
```
