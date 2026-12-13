# Hook order_given

<span class="hook-kind event">event</span> &nbsp; Party and loot

An order was given to the party from the order wheel.

## Signature

```gdscript
on(&"order_given", func(order: String, members: Array): ...)
```

| Argument | Type | What |
|---|---|---|
| `order` | `String` | attack, defend, hold, follow, regroup or stay_out |
| `members` | `Array` | the companions who heard it |


## Where the game calls it

KotorOrderWheel.order

## Example

```gdscript
func _mod_ready() -> void:
	on(&"order_given", func(order: String, members: Array):
		write_log("%s to %d" % [order, members.size()]))
```
