extends KotorMod
## Starlight Club: a planet, a level and a character of the mod's own.
##   - levels/stclub01: the club, made with tools/new_mod_level.py (a room, its floor, lights and a stage waypoint).
##     Replace stclub01a.glb with your own model, and walkmesh.json with its floor.
##   - add_planet: the club on the galaxy map; Travel takes the ship straight there.
##   - add_character / spawn_character: Vex Tallon, built on one of the game's appearances (their skeleton and
##     animations). A "body" and "head" of the mod's own (in a "models" folder) would give her a model of her own.
##   - Her conversation's "show" runs a scene once it ends: the camera on her, a line, then the game's own dance
##     animations on the stage, then a bow and the controls back.

const CLUB := "stclub01"
const STAGE := "STCLUB01_STAGE"

var _singer: Node3D
var _show_asked := false


func _mod_ready() -> void:
	add_character("singer", {"name": "Vex Tallon", "appearance": 47, "conversation": "mod_singer", "faction": "friendly",
			"tag": "VEX_TALLON"})
	add_planet("starlight", {"name": "Starlight Club", "text": "Climate: Controlled\nTerrain: Dance floor\nDocking: Private pad\n\nThe club everyone in three systems talks about, and Vex Tallon's stage.",
			"icon": "planet.png", "at": [640, 430], "module": CLUB})
	add_conversation_action("singer_show", func(_params, _owner): _show_asked = true)
	add_conversation_action("club_leave", func(_params, _owner): travel("003ebo"))
	on(&"level_loaded", func(module):
		if module == CLUB:
			_singer = spawn_character("singer", STAGE))
	on(&"conversation_ended", func(conv):
		if conv == "mod_singer" and _show_asked:
			_show_asked = false
			_show())


func _show() -> void:
	if _singer == null or not is_instance_valid(_singer):
		return
	begin_scene()
	show(_singer)
	await say(_singer, "This one's for you. Don't blink.")
	show(_singer, 5.5, true)
	play_animation(_singer, "dance", 6.0)
	await wait(6.0)
	play_animation(_singer, "dance1", 5.0)
	await wait(5.0)
	show(_singer)
	await say(_singer, "Thank you, thank you. Same time tomorrow.")
	end_scene()
