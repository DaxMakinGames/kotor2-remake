# Hook swoop_upgraded

<span class="hook-kind event">event</span> &nbsp; Character and progress

A swoop upgrade was bought at the swoop screen.

## Signature

```gdscript
on(&"swoop_upgraded", func(slot: int, level: int): ...)
```

| Argument | Type | What |
|---|---|---|
| `slot` | `int` | 0 Engine (gear speeds +20% a level), 1 Thrusters (acceleration +50% a level) |
| `level` | `int` | its level now |


## Where the game calls it

KotorSwoopUpgrades.buy

## Notes

The race scripts read the levels through SWMG_GetSwoopUpgrade.

## Example

```gdscript
func _mod_ready() -> void:
	on(&"swoop_upgraded", func(slot: int, level: int):
		write_log("swoop slot %d at %d" % [slot, level]))
```
