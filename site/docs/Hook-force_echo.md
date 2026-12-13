# Hook force_echo

<span class="hook-kind event">event</span> &nbsp; Story and world

The player meditated at a Force Echo and saw it; it's spent.

## Signature

```gdscript
on(&"force_echo", func(module: String, index: int, kind: String): ...)
```

| Argument | Type | What |
|---|---|---|
| `module` | `String` | the area |
| `index` | `int` | which of its echoes |
| `kind` | `String` | struggle, hiding or voice |


## Where the game calls it

KotorEchoes.meditate

## Notes

Heard after the scene and its reward. Spent echoes are kept in Kotor.echoes_found (module -> [index]).

## Example

```gdscript
func _mod_ready() -> void:
	on(&"force_echo", func(module: String, _index: int, kind: String):
		write_log("an echo in %s: %s" % [module, kind]))
```
