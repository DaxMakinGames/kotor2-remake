# Hook ambush

<span class="hook-kind event">event</span> &nbsp; Positioning, mastery and bounties

Bounty hunters came for the party.

## Signature

```gdscript
on(&"ambush", func(hunters: Array): ...)
```

| Argument | Type | What |
|---|---|---|
| `hunters` | `Array` | the hunters, leader first |


## Where the game calls it

KotorHunters.ambush

## Example

```gdscript
func _mod_ready() -> void:
	on(&"ambush", func(hunters: Array):
		write_log("%d hunters" % hunters.size()))
```
