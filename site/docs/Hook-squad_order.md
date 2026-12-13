# Hook squad_order

<span class="hook-kind event">event</span> &nbsp; Enemy behaviour

An enemy in a squad was just told what to do.

## Signature

```gdscript
on(&"squad_order", func(enemy: Node3D, order: String, target: Node3D): ...)
```

| Argument | Type | What |
|---|---|---|
| `enemy` | `Node3D` | the enemy |
| `order` | `String` | rally, fall_back, patch_up, back_off, cover or flank |
| `target` | `Node3D` | who it's fighting |


## Where the game calls it

KotorSquads.act

## Example

```gdscript
func _mod_ready() -> void:
	on(&"squad_order", func(enemy: Node3D, order: String, _target: Node3D):
		if order == "rally":
			write_log("%s rallies the squad" % enemy.name))
```
