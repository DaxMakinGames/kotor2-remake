# Hook area_discovered

<span class="hook-kind event">event</span> &nbsp; Story and world

An area was entered for the first time.

## Signature

```gdscript
on(&"area_discovered", func(module: String): ...)
```

| Argument | Type | What |
|---|---|---|
| `module` | `String` | the area |


## Where the game calls it

KotorAreas.came_in

## Notes

The party gets a little experience for it.

## Example

```gdscript
func _mod_ready() -> void:
	on(&"area_discovered", func(module: String):
		write_log("found " + module))
```
