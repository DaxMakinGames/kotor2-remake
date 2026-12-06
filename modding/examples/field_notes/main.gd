extends KotorMod
## Field Notes: a HUD widget (top left) counting the foes beaten on this level, and a menu page, after Map, listing
## each level's count. Both are plain Controls made in code; a mod could give scenes of its own instead.

var _tally: Label = null


func _mod_ready() -> void:
	on(&"died", func(who: Node3D, killer: Node3D) -> void:
		if who.is_in_group(&"hostile") and (killer == Kotor._player() or Kotor.party.has(killer)):
			var by: Dictionary = save_data().get("beaten", {})
			by[Kotor.current_module] = int(by.get(Kotor.current_module, 0)) + 1
			save_data()["beaten"] = by
			_show_tally())
	add_hud_widget("tally", func() -> Control:
		_tally = Label.new()
		_tally.add_theme_font_size_override("font_size", 14)
		_tally.modulate = Color(1, 1, 1, 0.8)
		_show_tally()
		return _tally, "top_left")
	add_menu_tab("Field Notes", func() -> Control: return NotesPage.new(self))


func _show_tally() -> void:
	if _tally != null and is_instance_valid(_tally):
		_tally.text = "Foes beaten here: %d" % int(save_data().get("beaten", {}).get(Kotor.current_module, 0))


class NotesPage extends VBoxContainer:
	var mod: KotorMod

	func _init(owner_mod: KotorMod) -> void:
		mod = owner_mod
		add_theme_constant_override("separation", 10)

	func page_opened() -> void:
		for c: Node in get_children():
			c.queue_free()
		add_child(KotorUiKit.heading("FOES BEATEN"))
		var by: Dictionary = mod.save_data().get("beaten", {})
		if by.is_empty():
			add_child(KotorUiKit.label("Nothing yet.", 15, KotorUiKit.DIM))
		for level: Variant in by:
			add_child(KotorUiKit.row(KotorLevels.name_of(String(level)), str(by[level])))
