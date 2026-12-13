# A stub of the game's scripts/kotor/kotor_script_engine.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorScriptEngine
extends RefCounted
const FUNCTIONS_PATH := "res://import/kotor/nwscript_functions.json"
const MAX_NESTED_SCRIPTS := 16
const COMMON_SCRIPTS := "res://import/kotor/ncs_common"     # scripts no level names itself, like force powers'
var script_dirs: Array
var deferred: Array
var missing: Dictionary[String, int]
var trace_calls: Variant
func _init() -> void:
	pass
func function_info(routine: int) -> Dictionary:
	return {}
func call_function(routine: int, args: Array, vm: KotorVM) -> Variant:
	return null
func unimplemented(fn: Dictionary, _args: Array, _vm: KotorVM) -> Variant:
	return null
func load_program(script_name: String) -> KotorNcs:
	return null
func warm(script_name: String, done: Dictionary) -> void:
	pass
func run_script(script_name: String, self_object: Variant = null, params := [], string_param := "",
		script_var := -1) -> int:
	return 0
func run_closure(closure: KotorVM.Closure, self_object: Variant = null) -> void:
	pass
