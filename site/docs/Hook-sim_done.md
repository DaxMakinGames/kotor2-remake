# Hook sim_done

<span class="hook-kind event">event</span> &nbsp; Factions, lessons and side jobs

A combat simulator run ended.

## Signature

```gdscript
on(&"sim_done", func(challenge: String, score: int, medal: int): ...)
```

| Argument | Type | What |
|---|---|---|
| `challenge` | `String` | the challenge |
| `score` | `int` | its score |
| `medal` | `int` | 0 none, 1 bronze, 2 silver, 3 gold |


## Where the game calls it

KotorSim.finish

## Example

```gdscript
func _mod_ready() -> void:
	on(&"sim_done", func(challenge: String, score: int, medal: int):
		write_log("%s %d (%d)" % [challenge, score, medal]))
```
