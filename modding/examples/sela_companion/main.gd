extends KotorMod
## Sela: add_companion makes her a full party member (her body is the game's appearance 137 for now: a mod would give
## her own with "body" and "head" from its models folder). She's waiting at party select from the start of a game,
## or comes along at once with the setting on. Her battle cries borrow Mira's.


func _mod_ready() -> void:
	add_option(&"join_at_once", "Sela joins at once (otherwise pick her at party select)", TYPE_BOOL, false)
	add_companion("sela", {
		"name": "Sela", "appearance": 137, "class": 3, "level": 3,
		"abilities": [14, 16, 12, 10, 12, 12], "skills": [0, 0, 2, 0, 2, 0, 3, 2],
		"feats": [5, 6, 8], "hit_points": 30, "force_points": 12, "alignment": 60,
		"gear": {"armor": "a_light_x02"}, "portrait": "po_sela", "influence": 55, "barks": "p_mira",
	})
	on(&"game_started", func(_new_game: bool) -> void:
		recruit_companion("sela", bool(setting(&"join_at_once"))))
