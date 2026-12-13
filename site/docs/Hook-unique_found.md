# Hook unique_found

<span class="hook-kind event">event</span> &nbsp; Positioning, mastery and bounties

Named gear was found and given to the party.

## Signature

```gdscript
on(&"unique_found", func(id: String, resref: String): ...)
```

| Argument | Type | What |
|---|---|---|
| `id` | `String` | its key in KotorUniques.LIST |
| `resref` | `String` | the item in the inventory |


## Where the game calls it

KotorUniques.give

## Example

```gdscript
func _mod_ready() -> void:
	on(&"unique_found", func(id: String, _resref: String):
		write_log("found " + id))
```
