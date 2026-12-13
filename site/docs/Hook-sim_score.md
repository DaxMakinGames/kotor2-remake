# Hook sim_score

<span class="hook-kind modifier">modifier</span> &nbsp; Factions, lessons and side jobs

A combat simulator run's score.

## Signature

```gdscript
hook(&"sim_score", func(value: int, ctx: Dictionary) -> int: ...)
```

**Value:** `int`, the score. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `challenge` | `String` | waves, elite, swarm, or a mod's |
| `wave` | `int` | waves finished |
| `time` | `float` | seconds |

## Where the game calls it

KotorSim.score

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"sim_score", func(score: int, _ctx: Dictionary) -> int:
		return score * 2)
```
