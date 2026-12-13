# A stub of the game's scripts/ui/kotor_progress_toast.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorProgressToast
extends CanvasLayer
signal carded(kind: String, title: String, sub: String)      # each card as it's made or added to: for tests and mods
const LAYER := 37
const HOLD := 3.2              # seconds on screen after the last thing added to it
const LONG_HOLD := 4.5         # journal updates and achievements: worth reading
const FADE := 0.25
const MERGE := 1.6             # seconds: another award this soon after joins the card already up
const WIDTH := 290.0
const TOP := 96.0              # under the HUD's top-right corner
const RIGHT := 24.0
const GAP := 8.0
const MOST := 5                # cards at once: a sixth sends the oldest on its way
const ICON := 34.0
const LIGHT := Color(0.62, 0.82, 1.0)
const DARK := Color(0.9, 0.35, 0.35)
const KIND_COLORS := {"xp": KotorUiKit.GOLD, "credits": KotorUiKit.GOLD, "item": KotorUiKit.ACCENT,
		"journal": Color(0.85, 0.88, 0.95), "achievement": KotorUiKit.GOLD, "combo": KotorUiKit.GOLD,
		"cache": KotorUiKit.GOOD, "level": KotorUiKit.GOLD, "influence": KotorUiKit.FORCE}
func xp(amount: int, source: String, before: Array, after: Array, ready: bool) -> void:
	pass
func alignment(amount: int, before: int, after: int) -> void:
	pass
func influence(who: String, moved: int, now: int) -> void:
	pass
func credits(amount: int) -> void:
	pass
func item(item_name: String, count := 1, pic: Texture2D = null) -> void:
	pass
func journal(quest: String, finished: bool) -> void:
	pass
func note(kind: String, title: String, sub := "", color := Color.WHITE, pic: Texture2D = null, merge := false, hold := HOLD) -> void:
	pass
func showing() -> Array:
	return []
func card_of(kind: String) -> Dictionary:
	return {}
