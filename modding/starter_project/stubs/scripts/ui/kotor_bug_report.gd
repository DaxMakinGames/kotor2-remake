# A stub of the game's scripts/ui/kotor_bug_report.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorBugReport
extends CanvasLayer
signal finished
const SCENE := "res://scenes/ui/bug_report.tscn"
var picture: Image                    # the game as it was when the report was opened (from the pause menu), or null
static func open(host: Node, game_picture: Image = null) -> KotorBugReport:
	return null
func gather_files() -> String:
	return ""
