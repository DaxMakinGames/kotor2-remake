# Hook power_cast

<span class="hook-kind event">event</span> &nbsp; Progress and records

A Force power was used.

## Signature

```gdscript
on(&"power_cast", func(caster: Node3D, power: int, target: Node3D): ...)
```

| Argument | Type | What |
|---|---|---|
| `caster` | `Node3D` | who used it |
| `power` | `int` | its id |
| `target` | `Node3D` | who it was used on (the caster for one on themselves) |


## Where the game calls it

KotorForce.cast, after its script and pieces

## Example

```gdscript
func _mod_ready() -> void:
	on(&"power_cast", func(caster: Node3D, power: int, _t: Node3D):
		write_log("%s used %d" % [caster.name, power]))
```
