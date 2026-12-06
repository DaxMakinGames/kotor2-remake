# Hook critical_hit

<span class="hook-kind event">event</span> &nbsp; Combat details

A blow was a confirmed critical.

## Signature

```gdscript
on(&"critical_hit", func(attacker: Node3D, victim: Node3D, multiplier: int): ...)
```

| Argument | Type | What |
|---|---|---|
| `attacker` | `Node3D` | who struck |
| `victim` | `Node3D` | who was struck |
| `multiplier` | `int` | what the damage was multiplied by |


## Where the game calls it

KotorCombat.resolve

## Notes

Heard before the damage lands, so the victim is still standing.

## Example

```gdscript
func _mod_ready() -> void:
	on(&"critical_hit", func(_a: Node3D, victim: Node3D, _m: int):
		write_log("critical on %s" % victim.name))
```
