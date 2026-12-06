# Hook effect_seconds

<span class="hook-kind modifier">modifier</span> &nbsp; Combat details

How long a timed effect lasts: a stun, a poison, a Force power's buff, a slow.

## Signature

```gdscript
hook(&"effect_seconds", func(value: float, ctx: Dictionary) -> float: ...)
```

**Value:** `float`, seconds (0 for one that lasts until taken off, which isn't passed here). Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `who` | `Node3D` | who it's on |
| `kind` | `String` | the effect: "stun", "poison", "paralyze", "movement_speed_decrease", "attack_increase"... |
| `amount` | `int` | the effect's own number |

## Where the game calls it

KotorEngineRules._apply_effect, after Force Mastery

## Notes

Visual effects and beams aren't passed.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"effect_seconds", func(s: float, ctx: Dictionary) -> float:
		return s * 0.5 if ctx["kind"] == "stun" and ctx["who"].is_in_group(&"player") else s)
```
