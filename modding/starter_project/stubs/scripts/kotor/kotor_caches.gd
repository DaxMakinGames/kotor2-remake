# A stub of the game's scripts/kotor/kotor_caches.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorCaches
extends Node
const PER_AREA := 2
const NOTICE_RANGE := 7.0            # metres: close enough for an Awareness check
const CHECK_EVERY := 0.75
const DC := 13
const APART := 12.0                  # metres between two caches, and from where the party came in
const CREDIT := "g_i_credits015"    # one credit each: a cache's are 25 to 90
const BITS := ["g_i_parts01", "g_i_progspike01", "g_i_secspike01", "g_i_medeqpmnt01", "g_i_adrnaline001", "g_i_adrnaline002"]
func reveal(cache: Node3D) -> void:
	pass
func open(cache: Node3D) -> void:
	pass
func contents(module: String, index: int) -> Array:
	return []
func clear() -> void:
	pass
func caches() -> Array[Node3D]:
	return []
