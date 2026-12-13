# A stub of the game's scripts/ui/kotor_hook_playground.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorHookPlayground
extends KotorModToolPanel
const LOG_MOST := 300
const MODIFIER_TEMPLATE := "# change value and give it back\nreturn value"
func _init() -> void:
	pass
static func arg_names(hook: String) -> Array[String]:
	return []
func watch(hook: String) -> Callable:
	return Callable()
static func short(v: Variant) -> String:
	return ""
static func source_for(hook: String, code: String) -> String:
	return ""
func run_snippet(hook: String, code: String) -> String:
	return ""
func stop_snippet(hook: String) -> void:
	pass
func is_running(hook: String) -> bool:
	return false
func is_watching(hook: String) -> bool:
	return false
func log_lines() -> Array[String]:
	return []
