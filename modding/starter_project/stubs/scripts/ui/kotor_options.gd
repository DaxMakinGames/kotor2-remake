# A stub of the game's scripts/ui/kotor_options.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorOptions
extends CanvasLayer
signal finished
const SCENE := "res://scenes/ui/menu/options.tscn"
const SCALE_NAMES := ["Performance (50%)", "Balanced (59%)", "Quality (67%)", "Ultra quality (77%)", "Native (100%)"]
const LISTEN_SECONDS := 5.0            # no key or button in this long: the row goes back as it was
const SHARPNESS := {"Soft": 0.4, "Balanced": 0.8, "Sharp": 1.0}
const ROW_CONTROL_WIDTH := 300.0
const CARD_WIDTH := 0.0                # cards fill the page's column
const COLUMN_WIDTH := 600.0            # the least a tab's column is; it fills the screen's width
