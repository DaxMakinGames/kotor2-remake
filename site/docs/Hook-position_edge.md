# Hook position_edge

<span class="hook-kind modifier">modifier</span> &nbsp; Positioning, mastery and bounties

What flanking, cover or a takedown out of Stealth Mode gives an attack.

## Signature

```gdscript
hook(&"position_edge", func(value: Dictionary, ctx: Dictionary) -> Dictionary: ...)
```

**Value:** `Dictionary`, {attack, damage, defense, takedown, multiplier, words}: to hit, damage, the target's Defense, ""/"kill"/"strike", the critical multiplier for a takedown, and the word the combat log adds. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `attacker` | `Node3D` | who attacks |
| `victim` | `Node3D` | who's attacked |

## Where the game calls it

KotorPositioning.edge

## Notes

Asked for every attack, for both sides.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"position_edge", func(edge: Dictionary, _ctx: Dictionary) -> Dictionary:
		if edge["words"] == "flanked":
			edge["attack"] = 4
		return edge)
```
