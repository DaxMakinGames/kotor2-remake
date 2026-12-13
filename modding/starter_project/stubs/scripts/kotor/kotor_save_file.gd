# A stub of the game's scripts/kotor/kotor_save_file.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorSaveFile
extends RefCounted
const EXT := ".ksav"
const MAGIC := "KSAV"
const FORMAT := 2
const PACKING := FileAccess.COMPRESSION_ZSTD
static func is_one(path: String) -> bool:
	return false
static func write(path: String, state: Dictionary, summary: Dictionary, picture: Image) -> bool:
	return false
static func read_summary(path: String) -> Dictionary:
	return {}
static func read_picture(path: String) -> Image:
	return null
static func read_state(path: String) -> Dictionary:
	return {}
