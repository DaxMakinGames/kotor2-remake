# Hook cache_found

<span class="hook-kind event">event</span> &nbsp; Party and loot

A hidden cache was opened.

## Signature

```gdscript
on(&"cache_found", func(module: String, index: int): ...)
```

| Argument | Type | What |
|---|---|---|
| `module` | `String` | the area |
| `index` | `int` | which of the area's caches |


## Where the game calls it

KotorCaches.open

## Example

```gdscript
func _mod_ready() -> void:
	on(&"cache_found", func(module: String, _i: int):
		write_log("cache in " + module))
```
