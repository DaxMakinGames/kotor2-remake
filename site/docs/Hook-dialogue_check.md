# Hook dialogue_check

<span class="hook-kind modifier">modifier</span> &nbsp; Skills and checks

Whether a conversation's line or reply is offered: the answer of the script that guards it.

## Signature

```gdscript
hook(&"dialogue_check", func(value: bool, ctx: Dictionary) -> bool: ...)
```

**Value:** `bool`, true to offer it. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `conv` | `String` | the conversation |
| `script` | `String` | the condition script, lower case |
| `params` | `Array` | its five numbers and its string |
| `owner` | `Node` | who the conversation is with |

## Where the game calls it

Kotor.cond (every conversation condition, the game's and mods' own)

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"dialogue_check", func(ok: bool, ctx: Dictionary) -> bool:
		return true if ctx["script"] == "c_hasitem" and setting(&"cheat") else ok)
```
