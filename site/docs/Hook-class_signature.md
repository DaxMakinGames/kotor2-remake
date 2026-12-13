# Hook class_signature

<span class="hook-kind modifier">modifier</span> &nbsp; Combat details

A character's class signature.

## Signature

```gdscript
hook(&"class_signature", func(value: String, ctx: Dictionary) -> String: ...)
```

**Value:** `String`, veteran, evasive, opportunist, bulwark, focus, resolve, a mod's own, or "". Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `key` | `String` | the character's sheet key |

## Where the game calls it

KotorClassIdentity.of_key

## Notes

KotorClassIdentity.SIGNATURES takes new signatures at a mod's start: {name, shows, values}. Only with Combat style Modern.

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"class_signature", func(id: String, _ctx: Dictionary) -> String:
		return "bulwark" if id == "veteran" else id)
```
