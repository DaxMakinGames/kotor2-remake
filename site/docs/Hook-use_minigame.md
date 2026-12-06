# Hook use_minigame

<span class="hook-kind modifier">modifier</span> &nbsp; Skills and checks

Whether a lock, terminal or repair is played as a minigame rather than the dice.

## Signature

```gdscript
hook(&"use_minigame", func(value: bool, ctx: Dictionary) -> bool: ...)
```

**Value:** `bool`, Options → Skill checks: Minigame. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `kind` | `String` | "lock" or "slicing" |
| `dc` | `int` | its difficulty |

## Where the game calls it

KotorSkillGame.wanted

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"use_minigame", func(on: bool, ctx: Dictionary) -> bool:
		return on or ctx["dc"] >= 30)
```
