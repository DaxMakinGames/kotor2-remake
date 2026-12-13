# A stub of the game's scripts/ui/kotor_mods_screen.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorModsScreen
extends CanvasLayer
signal finished
const SCENE := "res://scenes/ui/menu/mods_screen.tscn"
const ICON_SIZE := 40
const NO_COLLECTION := "Your mods (no collection)"
const WIKI := "https://daxmakingames.github.io/kotor2-remake/Modding-Wiki/"          # the modding wiki (GitHub Pages, built from modding_wiki/)
const FILTERS := ["All mods", "On", "Off", "With settings", "With conflicts"]   # then "Kind: ..." for each kind found
static func open(host: Node) -> KotorModsScreen:
	return null
static func main_folder() -> String:
	return ""
func open_tool(panel: KotorModToolPanel) -> KotorModToolPanel:
	return null
static func square_icon(tex: Texture2D, size: int) -> Control:
	return null
static func build_settings(into: Container, mod_id := "") -> int:
	return 0
