# Hook grenade_effect

<span class="hook-kind modifier">modifier</span> &nbsp; Combat details

What a grenade does when it goes off, read from its item.

## Signature

```gdscript
hook(&"grenade_effect", func(value: Dictionary, ctx: Dictionary) -> Dictionary: ...)
```

**Value:** `Dictionary`, damage, droid_damage, radius (metres), dc, save (0 Fortitude, 1 Reflex, 2 Will), half (a save halves it), hold (seconds stunned), knockdown, poison, poison_every, poison_for. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `resref` | `String` | the grenade |

## Where the game calls it

KotorQuickItems.grenade_effect (the party's and enemies' throws)

## Notes

Change a copy's fields and return it.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"grenade_effect", func(g: Dictionary, _ctx: Dictionary) -> Dictionary:
		g["radius"] = g["radius"] * 1.5
		return g)
```
