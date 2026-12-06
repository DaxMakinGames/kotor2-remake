# Hook mine_set

<span class="hook-kind event">event</span> &nbsp; Combat details

The player set a mine from a kit.

## Signature

```gdscript
on(&"mine_set", func(mine: Area3D, type: int): ...)
```

| Argument | Type | What |
|---|---|---|
| `mine` | `Area3D` | the mine's trigger |
| `type` | `int` | its kind (traps.2da's row) |


## Where the game calls it

KotorTraps.set_mine

## Example

```gdscript
func _mod_ready() -> void:
	on(&"mine_set", func(_mine: Area3D, _type: int):
		save_data()["mines"] = int(save_data().get("mines", 0)) + 1)
```
