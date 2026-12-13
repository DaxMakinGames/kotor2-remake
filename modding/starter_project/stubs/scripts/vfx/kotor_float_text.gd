# A stub of the game's scripts/vfx/kotor_float_text.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorFloatText
extends RefCounted
const RISE := 0.55
const SECONDS := 1.0
const SPREAD := 0.42
const PIXELS := 0.0016             # of the screen's height, for each point of font
const ABOVE := -0.1             # from the middle of the body: above it is the enemy's nameplate
const NORMAL_SIZE := 34
const BIG_SIZE := 52
const CRIT_SIZE := 74
const POP := 1.45                  # how far a number swells as it appears, then settles
const CRIT_SHAKE := 0.05           # metres a critical shakes side to side
const TYPE_COLORS := {
	1: Color(0.92, 0.88, 0.82),     # bludgeoning
	2: Color(0.95, 0.92, 0.85),     # piercing
	4: Color(1.0, 1.0, 1.0),        # slashing
	16: Color(0.6, 1.0, 0.35),      # acid
	32: Color(0.55, 0.9, 1.0),      # cold
	64: Color(0.65, 0.85, 1.0),     # light side
	128: Color(1.0, 0.92, 0.35),    # electrical
	256: Color(1.0, 0.6, 0.25),     # fire
	512: Color(0.78, 0.45, 1.0),    # dark side
	1024: Color(0.95, 0.65, 1.0),   # sonic
	2048: Color(0.45, 0.7, 1.0),    # ion
	4096: Color(1.0, 0.5, 0.35),    # blaster
}
const SABER_COLOR := Color(0.85, 0.95, 1.0)
const POOL_MOST := 24                # numbers kept for reuse once they've faded; more at once are made and let go
static func show_on(who: Node3D, text: String, color: Color, big := false) -> Label3D:
	return null
static func damage(who: Node3D, amount: int, kind: int, critical: bool, party: bool, saber := false) -> Label3D:
	return null
static func damage_color(kind: int, party: bool, saber := false) -> Color:
	return Color()
static func kept() -> int:
	return 0
