# Hook swoop_upgrade_cost

<span class="hook-kind modifier">modifier</span> &nbsp; Character and progress

The credits the next level of a swoop upgrade costs. Return a new number to change it.

## Signature

```gdscript
hook(&"swoop_upgrade_cost", func(value: , ctx: Dictionary) -> : ...)
```

**Value:** ``, . Return it, changed or not. Returning `null` keeps it.

**ctx** is empty.

## Where the game calls it

KotorSwoopUpgrades.next_cost

## Notes

The context has "slot" (0 Engine, 1 Thrusters) and "level" (the level being bought).

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"swoop_upgrade_cost", func(cost: int, _ctx: Dictionary) -> int:
		return cost / 2)
```
