# A stub of the game's scripts/kotor/kotor_build.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorBuild
const ISSUES := "https://github.com/DaxMakinGames/kotor2-remake/issues/new"
const TEST_ROOT := "user://test_run/"
const TEMPLATE := "bug_report.yml"
static var RUNNING
static var CRASHES
static var crashed_log
static func user_root() -> String:
	return ""
static func version() -> String:
	return ""
static func label() -> String:
	return ""
static func machine() -> String:
	return ""
static func graphics() -> String:
	return ""
static func where() -> String:
	return ""
static func mods_on() -> String:
	return ""
static func log_folder() -> String:
	return ""
static func tidy(path: String) -> String:
	return ""
static func details(what_happened := "") -> String:
	return ""
static func issue_url(what_happened := "") -> String:
	return ""
static func start_session() -> void:
	pass
static func read_marker() -> Dictionary:
	return {}
static func note_running(fields: Dictionary) -> void:
	pass
static func end_session() -> void:
	pass
static func dismiss_crash() -> void:
	pass
