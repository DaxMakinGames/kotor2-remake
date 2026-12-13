# A stub of the game's scripts/mods/kotor_mod_errors.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorModErrors
extends Logger
const MOST := 20                       # kept per mod
const BACKTRACE_LINE := "] "           # a backtrace frame in the log: "    [0] func (res://path.gd:12)"
static var by_mod: Dictionary[String, Array]
static var told: Dictionary[String, bool]
static func start() -> void:
	pass
## the first mod one of [files] belongs to, or ""
static func mod_of_files(files: Array) -> String:
	return ""
## an error counted against [mod_id]; the player is told once a session
static func note(mod_id: String, text: String, file := "", line := 0) -> void:
	pass
static func count(mod_id: String) -> int:
	return 0
## this session's mod errors, for a bug report
static func summary() -> String:
	return ""
## the mod whose scripts are in [log_text]'s backtraces (a crash's log), or "": the one named most
static func suspect_in_log(log_text: String, folders: Dictionary) -> String:
	return ""
static func clear() -> void:
	pass
