@tool
extends EditorPlugin
## The KOTOR Mod Kit dock (right side of the editor).

var _dock: Control


func _enter_tree() -> void:
	_dock = (load("res://addons/kotor_mod_kit/kit_dock.gd") as GDScript).new()
	_dock.name = "KOTOR Mod Kit"
	add_control_to_dock(DOCK_SLOT_RIGHT_UL, _dock)


func _exit_tree() -> void:
	if _dock != null:
		remove_control_from_docks(_dock)
		_dock.queue_free()
