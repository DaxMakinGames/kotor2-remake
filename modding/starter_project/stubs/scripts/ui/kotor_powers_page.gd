# A stub of the game's scripts/ui/kotor_powers_page.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorPowersPage
extends KotorMenuPage
const ICON_SIZE := 30
const SIDES := {"G": "LIGHT SIDE", "E": "DARK SIDE", "-": "UNIVERSAL"}
const SIDE_COLORS := {"G": Color(0.55, 0.78, 1.0), "E": Color(1.0, 0.5, 0.5), "-": Color(0.78, 0.74, 1.0)}
const FILTERS := ["All", "On the wheel", "Light", "Dark", "Universal", "Passive"]
const FILTER_SIDE := {"Light": "G", "Dark": "E", "Universal": "-"}
const ON := "ON WHEEL"
const PASSIVE := "PASSIVE"
const HINT_KEYS := "Click or Enter puts a power on the wheel or takes it off    [ and ] move it round    Q and E change page    O or Esc to close"
const HINT_PAD := "A puts a power on the wheel or takes it off    LT and RT filter    X and Y move it round    LB and RB change page    B closes"
var key
static func slots() -> int:
	return 0
const SHOWS := ["Skills", "Feats", "Mastery", "Force powers"]
var shows
func show_list(which: String) -> void:
	pass
class PowerRing extends Control:
	signal picked(id: int)
	const RADIUS := 112.0
	const HOLE := 46.0
	const ICON := 34.0
	func show_wheel(key: String, ids: Array, lit: int) -> void:
		pass
	func highlight(id: int) -> void:
		pass
