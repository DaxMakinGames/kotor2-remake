# Hook echo_kind

<span class="hook-kind modifier">modifier</span> &nbsp; Story and world

What a Force Echo shows: a struggle, a hiding place or a voice.

## Signature

```gdscript
hook(&"echo_kind", func(value: String, ctx: Dictionary) -> String: ...)
```

**Value:** `String`, struggle, hiding or voice. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `module` | `String` | the area |
| `index` | `int` | which of the area's echoes (0 or 1) |

## Where the game calls it

KotorEchoes.kind_of

## Notes

Asked when the echo is played and when a spent hiding echo's unopened cache is put back on returning to the area, so give the same answer for the same echo. A struggle grants +1 attack and damage for two minutes, a hiding place leaves a cache, a voice gives experience.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"echo_kind", func(kind: String, ctx: Dictionary) -> String:
		return "hiding" if String(ctx["module"]).begins_with("30") else kind)
```
