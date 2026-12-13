# A stub of the game's scripts/ui/kotor_party_page.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorPartyPage
extends KotorMenuPage
const LEVEL_UP_SCENE := "res://scenes/ui/menu/level_up.tscn"
var key
func select_member(member_key: String) -> void:
	pass
const EXPLAIN := {
	"auto_level": "Picks their new skills, feats and powers for them each time they gain a level.",
	"order": "Where they stay and whether they join a fight.",
	"heal_at": "How hurt they get before using a medpac from the party's supply.",
	"style": "Chase closes in to fight. Stay back keeps their distance and shoots.",
	"powers": "Which of their Force powers they use on their own.",
	"force_keep": "Force points they hold back. Only healing powers spend what's kept back.",
	"grenades": "Whether they throw grenades from the party's supply. Outnumbered means three enemies or more.",
}
const ROW_HEIGHT := 44.0               # a slot is the same height worn or empty
const ITEM_ROW_HEIGHT := 50.0          # the things to put in it, on the right
const ICON_SIZE := 26
const WELL := 34.0                     # the square an item's icon sits in
