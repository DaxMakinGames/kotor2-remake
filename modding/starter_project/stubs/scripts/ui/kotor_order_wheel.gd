# A stub of the game's scripts/ui/kotor_order_wheel.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorOrderWheel
extends CanvasLayer
const LAYER := 26
const RADIUS := 150.0
const INNER := 52.0
const ORDERS := [["attack", "Attack my target"], ["defend", "Defend me"], ["hold", "Hold here"],
		["follow", "Follow me"], ["regroup", "Regroup"], ["stay_out", "Stay out of it"]]
var picked
var who
static func open(parent: Node) -> KotorOrderWheel:
	return null
func point(dir: Vector2) -> void:
	pass
static func index_for(dir: Vector2) -> int:
	return 0
func change_who(by: int) -> void:
	pass
func close(give: bool) -> void:
	pass
static func order(what: String, members: Array) -> void:
	pass
