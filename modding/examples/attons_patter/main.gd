extends KotorMod
## Atton's Patter: conversation_patches/101atton.json adds an answer to Atton's "Atton... Atton Rand" (entry e5) and
## the line it leads to (joke.dialogue). The answer shows until it's been asked once: a check and an action of the mod's.


func _mod_ready() -> void:
	add_conversation_check("attons_patter_not_asked", func(_params: Array) -> bool:
		return not bool(save_data().get("asked", false)))
	add_conversation_action("attons_patter_asked", func(_params: Array, _owner: Variant) -> void:
		save_data()["asked"] = true)
