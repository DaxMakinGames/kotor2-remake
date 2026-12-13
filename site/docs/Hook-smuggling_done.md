# Hook smuggling_done

<span class="hook-kind event">event</span> &nbsp; Factions, lessons and side jobs

A smuggling run ended.

## Signature

```gdscript
on(&"smuggling_done", func(run: Dictionary, delivered: bool): ...)
```

| Argument | Type | What |
|---|---|---|
| `run` | `Dictionary` | the run |
| `delivered` | `bool` | delivered, or lost to a search or dumped |


## Where the game calls it

KotorSmuggling

## Example

```gdscript
func _mod_ready() -> void:
	on(&"smuggling_done", func(run: Dictionary, delivered: bool):
		write_log("%s: %s" % [run["goods"], delivered]))
```
