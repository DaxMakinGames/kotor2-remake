# Hook upgrade_fitted

<span class="hook-kind event">event</span> &nbsp; Party and loot

An upgrade was fitted to an item at a workbench, or taken out.

## Signature

```gdscript
on(&"upgrade_fitted", func(item: String, upgrade: String, made: String): ...)
```

| Argument | Type | What |
|---|---|---|
| `item` | `String` | the item it went into |
| `upgrade` | `String` | the upgrade ("" when one was taken out) |
| `made` | `String` | the upgraded item now |


## Where the game calls it

KotorCrafting.fit

## Example

```gdscript
func _mod_ready() -> void:
	on(&"upgrade_fitted", func(_item: String, upgrade: String, _made: String):
		if upgrade != "":
			write_log("fitted " + upgrade))
```
