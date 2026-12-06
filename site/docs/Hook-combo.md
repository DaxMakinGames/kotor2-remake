# Hook combo

<span class="hook-kind event">event</span> &nbsp; Party and loot

A party combo landed: two of the party acted on one enemy within a round, in a fitting pair.

## Signature

```gdscript
on(&"combo", func(id: String, first: Node3D, second: Node3D, target: Node3D): ...)
```

| Argument | Type | What |
|---|---|---|
| `id` | `String` | "push_strike", "stun_finish", "crossfire", "blade_dance", "lightning_rod", "mind_and_blade" |
| `first` | `Node3D` | who did the first half |
| `second` | `Node3D` | who finished it |
| `target` | `Node3D` | the enemy |


## Where the game calls it

KotorCombos.land

## Example

```gdscript
func _mod_ready() -> void:
	on(&"combo", func(id: String, _a: Node3D, _b: Node3D, _t: Node3D):
		write_log("combo " + id))
```
