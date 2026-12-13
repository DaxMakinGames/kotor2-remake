# Hook mastery_rank

<span class="hook-kind event">event</span> &nbsp; Positioning, mastery and bounties

A weapon kind or a form reached a new mastery rank.

## Signature

```gdscript
on(&"mastery_rank", func(key: String, track: String, rank: int): ...)
```

| Argument | Type | What |
|---|---|---|
| `key` | `String` | the character |
| `track` | `String` | "saber", "melee", "ranged", "unarmed" or "form:<power id>" |
| `rank` | `int` | 1 Adept to 4 Master |


## Where the game calls it

KotorMastery.gain

## Example

```gdscript
func _mod_ready() -> void:
	on(&"mastery_rank", func(key: String, track: String, rank: int):
		write_log("%s %s %d" % [key, track, rank]))
```
