# Hook tactics_changed

<span class="hook-kind event">event</span> &nbsp; Companions and alignment

A companion's role or one of its tactics changed (the Character page's role and switches, or the Party page's settings).

## Signature

```gdscript
on(&"tactics_changed", func(key: String): ...)
```

| Argument | Type | What |
|---|---|---|
| `key` | `String` | the companion's sheet key |


## Where the game calls it

KotorPartyAI.set_role, KotorPartyAI.set_toggle

## Notes

Read the new values with KotorPartyAI.role_of(key) and KotorPartyAI.tactic(node, what).

## Example

```gdscript
func _mod_ready() -> void:
	on(&"tactics_changed", func(key: String):
		write_log("%s is now %s" % [key, KotorPartyAI.role_of(key)]))
```
