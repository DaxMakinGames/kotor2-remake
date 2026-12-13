# A stub of the game's scripts/kotor/kotor_vm.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorVM
extends RefCounted
class Closure extends RefCounted:
	var program: KotorNcs
	var pc
	var bp_cells
	var sp_cells
	var self_object: Variant
	var params
	var string_param
const DEFAULT_BUDGET := 200000
const OBJECT_SELF := 0
const OBJECT_INVALID := 1
var engine: KotorScriptEngine
var program: KotorNcs
var self_object: Variant
var params
var string_param
var script_var
var budget
var error
var type_errors
var steps
var final_stack_size
func _init(script_engine: KotorScriptEngine) -> void:
	pass
func run(ncs: KotorNcs, self_obj: Variant = null, int_params := [], str_param := "") -> int:
	return 0
func run_closure(closure: Closure) -> void:
	pass
