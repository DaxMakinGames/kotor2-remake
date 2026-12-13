# Hook force_slam

<span class="hook-kind event">event</span> &nbsp; Combat details

A thrown body hit something: a wall or crate, the floor below a ledge, or someone it flew into.

## Signature

```gdscript
on(&"force_slam", func(who: Node3D, what: String, damage: int): ...)
```

| Argument | Type | What |
|---|---|---|
| `who` | `Node3D` | who took the hit |
| `what` | `String` | wall, ledge or body |
| `damage` | `int` | the damage it did |


## Where the game calls it

KotorForcePhysics._hurt

## Notes

Heard after the damage is dealt, so the one hit may have died of it.

## Example

```gdscript
func _mod_ready() -> void:
	on(&"force_slam", func(who: Node3D, what: String, damage: int):
		if what == "wall":
			write_log("%s slammed for %d" % [who.name, damage]))
```
