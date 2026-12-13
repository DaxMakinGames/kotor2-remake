# A stub of the game's scripts/vfx/kotor_env_map.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorEnvMap
const DIR := "res://import/kotor/envmaps/"
const TEXINFO := "res://import/kotor/texinfo.json"
const SHADER = null
static func txi_value(tex_name: String, keys: Array) -> String:
	return ""
static func normal_map(name: String) -> Texture2D:
	return null
static func env_of(tex_name: String) -> String:
	return ""
static func cube(name: String) -> Cubemap:
	return null
static func apply(mat: BaseMaterial3D, tex_name: String) -> void:
	pass
