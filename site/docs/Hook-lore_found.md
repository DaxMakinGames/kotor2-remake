# Hook lore_found

<span class="hook-kind event">event</span> &nbsp; Story and world

A conversation named a person, place or event from the lore table for the first time; its card is about to show and the journal keeps it.

## Signature

```gdscript
on(&"lore_found", func(lore_name: String): ...)
```

| Argument | Type | What |
|---|---|---|
| `lore_name` | `String` | the entry's name |


## Where the game calls it

KotorLore.learn_from

## Notes

Add entries with add_lore(). Options: Lore cards turns the cards (and this hook) off.

## Example

```gdscript
func _mod_ready() -> void:
	on(&"lore_found", func(lore_name: String):
		write_log("learned of %s" % lore_name))
```
