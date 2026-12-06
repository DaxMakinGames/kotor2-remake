# Hook can_join_party

<span class="hook-kind modifier">modifier</span> &nbsp; Party and loot

Whether a companion can be picked at party select.

## Signature

```gdscript
hook(&"can_join_party", func(value: bool, ctx: Dictionary) -> bool: ...)
```

**Value:** `bool`, false when a script made them unselectable. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `npc` | `int` | their party slot (0 Atton, 1 Bao-Dur...) |
| `template` | `String` | their template, as "p_atton" |

## Where the game calls it

Kotor.can_select_member

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"can_join_party", func(ok: bool, ctx: Dictionary) -> bool:
		return ok and ctx["template"] != "p_hk47")
```
