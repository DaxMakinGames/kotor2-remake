# Hook effect_applied

<span class="hook-kind event">event</span> &nbsp; Combat details

An effect landed on someone.

## Signature

```gdscript
on(&"effect_applied", func(who: Node3D, kind: String, seconds: float): ...)
```

| Argument | Type | What |
|---|---|---|
| `who` | `Node3D` | who it's on |
| `kind` | `String` | the effect, as in effect_seconds |
| `seconds` | `float` | how long it lasts (0 for lasting or instant) |


## Where the game calls it

KotorEngineRules._apply_effect

## Notes

Not for an effect they were immune to.

## Example

```gdscript
func _mod_ready() -> void:
	on(&"effect_applied", func(who: Node3D, kind: String, _s: float):
		if kind == "poison" and who.is_in_group(&"player"):
			write_log("poisoned"))
```
