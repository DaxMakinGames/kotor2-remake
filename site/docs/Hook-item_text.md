# Hook item_text

<span class="hook-kind modifier">modifier</span> &nbsp; Party and loot

An item's description where the inventory, the character's equipment and the workbench show it.

## Signature

```gdscript
hook(&"item_text", func(value: String, ctx: Dictionary) -> String: ...)
```

**Value:** `String`, the description. Return it, changed or not. Returning `null` keeps it.

**ctx** holds:

| Key | Type | What |
|---|---|---|
| `resref` | `String` | the item |

## Where the game calls it

KotorInventoryUI, KotorPartyPage, KotorCraftingUI

## Example

```gdscript
func _mod_ready() -> void:
	hook(&"item_text", func(text: String, ctx: Dictionary) -> String:
		return text + "\n\nSells well on Nar Shaddaa." if ctx["resref"].begins_with("g_w_") else text)
```
