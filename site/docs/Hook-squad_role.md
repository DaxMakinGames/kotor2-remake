# Hook squad_role

<span class="hook-kind modifier">modifier</span> &nbsp; Enemy behaviour

The role an enemy takes in a squad the first time it acts in a fight.

## Signature

```gdscript
hook(&"squad_role", func(value: String, ctx: Dictionary) -> String: ...)
```

**Value:** `String`, shooter, flanker, leader or fighter; "" for the old ways. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `enemy` | `Node3D` | the enemy |
| `squad` | `Array[Node3D]` | the enemies fighting near it, itself among them |

## Where the game calls it

KotorSquads.role_of

## Notes

Asked once per enemy and kept. Squad tactics follow Options → Gameplay → enemy cleverness: none at simple, roles and falling back at normal, cover and going for the leader's target at clever.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"squad_role", func(role: String, ctx: Dictionary) -> String:
		return "leader" if String(ctx["enemy"].name).contains("captain") else role)
```
