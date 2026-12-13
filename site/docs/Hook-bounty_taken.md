# Hook bounty_taken

<span class="hook-kind event">event</span> &nbsp; Positioning, mastery and bounties

A contract was taken at a bounty board.

## Signature

```gdscript
on(&"bounty_taken", func(contract: Dictionary): ...)
```

| Argument | Type | What |
|---|---|---|
| `contract` | `Dictionary` | id, planet, mark, kind, name, module, template, count, left, credits, parts |


## Where the game calls it

KotorBounties.take

## Example

```gdscript
func _mod_ready() -> void:
	on(&"bounty_taken", func(c: Dictionary):
		write_log(String(c["name"])))
```
