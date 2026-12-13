# Hook bounty_done

<span class="hook-kind event">event</span> &nbsp; Positioning, mastery and bounties

A bounty's last target was beaten.

## Signature

```gdscript
on(&"bounty_done", func(contract: Dictionary): ...)
```

| Argument | Type | What |
|---|---|---|
| `contract` | `Dictionary` | the contract |


## Where the game calls it

KotorBounties.beaten

## Example

```gdscript
func _mod_ready() -> void:
	on(&"bounty_done", func(c: Dictionary):
		write_log("done: " + String(c["name"])))
```
