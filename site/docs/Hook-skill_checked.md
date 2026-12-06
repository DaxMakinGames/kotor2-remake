# Hook skill_checked

<span class="hook-kind event">event</span> &nbsp; Skills and checks

A skill check outside combat was made.

## Signature

```gdscript
on(&"skill_checked", func(who: Node, skill: String, total: int, dc: int, passed: bool): ...)
```

| Argument | Type | What |
|---|---|---|
| `who` | `Node` | who tried |
| `skill` | `String` | as in skill_check |
| `total` | `int` | the total |
| `dc` | `int` | what it had to reach |
| `passed` | `bool` | whether it did |


## Where the game calls it

KotorMods.skill_check

## Example

```gdscript
func _mod_ready() -> void:
	on(&"skill_checked", func(_who: Node, skill: String, _t: int, _dc: int, passed: bool):
		if skill == "security" and not passed:
			write_log("the lock held"))
```
