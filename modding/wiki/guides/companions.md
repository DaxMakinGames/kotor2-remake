# Companions of your own

```gdscript
func _mod_ready() -> void:
	add_companion("sela", {"name": "Sela", "appearance": 137, "class": 3, "level": 3,
			"abilities": [14, 16, 12, 10, 12, 12], "gear": {"armor": "a_light_x02"},
			"portrait": "po_sela", "influence": 55, "barks": "p_mira", "conversation": "sela_talk"})
	on(&"game_started", func(_new: bool) -> void: recruit_companion("sela", false))
```

A companion is a full party member: picked at party select, with influence (from 50, or where you start it), a sheet
that levels and equips, Force powers, battle cries (another companion's set, or `{"battle": ["sela_cry1"], ...}` from
your sounds), their own conversation (its opening's conditions mark it new on the HUD), and their place in the save.
`recruit_companion(key, true)` brings them along at once if there's room. Their party slot (from 100 up) is the same
every time, for `influence_change` and scripts. `modding/examples/sela_companion`.
