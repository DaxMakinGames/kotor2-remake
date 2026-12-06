# Hook party_changed

<span class="hook-kind event">event</span> &nbsp; Party and loot

Someone joined or left the party.

## Signature

```gdscript
on(&"party_changed", func(members: Array): ...)
```

| Argument | Type | What |
|---|---|---|
| `members` | `Array` | the party's templates now, in order |


## Where the game calls it

Kotor.join_party and leave_party

## Example

```gdscript
func _mod_ready() -> void:
	on(&"party_changed", func(members: Array):
		write_log("party: %s" % ", ".join(members)))
```
