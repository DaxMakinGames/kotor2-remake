# Hook ng_plus_scale

<span class="hook-kind modifier">modifier</span> &nbsp; Game flow

Levels enemies gain in New Game Plus.

## Signature

```gdscript
hook(&"ng_plus_scale", func(value: int, ctx: Dictionary) -> int: ...)
```

**Value:** `int`, attack, damage and Defense added. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `cycle` | `int` | how many times over |

## Where the game calls it

KotorNewGamePlus.scale

## Notes

Health grows 25% a cycle as well.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"ng_plus_scale", func(levels: int, _ctx: Dictionary) -> int:
		return levels * 2)
```
