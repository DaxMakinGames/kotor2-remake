@tool
class_name KotorModPacker
extends RefCounted
## A mod folder as the one .zip players drop in the game's mods folder: mods/<id>/... inside, which is where the game
## mounts it. Godot's own zip writer, so it works the same on every system (the mod starter project's Package .zip and
## the KOTOR dock). Editor files (.import, .uid, .godot) stay out.

const SKIP_EXT := ["import", "uid", "tmp"]
const SKIP_NAMES := [".DS_Store", ".godot", ".git", "dist"]


## [folder] packed into [out_dir]/<id>.zip; the zip's path, or "" (and why in [problems])
static func pack(folder: String, out_dir: String, problems: Array[String] = []) -> String:
	folder = ProjectSettings.globalize_path(folder)
	var info: Variant = JSON.parse_string(FileAccess.get_file_as_string(folder.path_join("mod.json")))
	if not info is Dictionary or String((info as Dictionary).get("id", "")) == "":
		problems.append("mod.json has no id")
		return ""
	var id := String(info["id"])
	out_dir = ProjectSettings.globalize_path(out_dir)
	DirAccess.make_dir_recursive_absolute(out_dir)
	var path := out_dir.path_join(id + ".zip")
	var zip := ZIPPacker.new()
	if zip.open(path) != OK:
		problems.append("can't write %s" % path)
		return ""
	for rel: String in files_in(folder):
		zip.start_file("mods/%s/%s" % [id, rel])
		zip.write_file(FileAccess.get_file_as_bytes(folder.path_join(rel)))
		zip.close_file()
	zip.close()
	return path


## every file under [folder] a mod ships, as paths relative to it
static func files_in(folder: String, prefix := "") -> PackedStringArray:
	var out := PackedStringArray()
	var here := folder.path_join(prefix) if prefix != "" else folder
	for f: String in DirAccess.get_files_at(here):
		if not SKIP_NAMES.has(f) and not SKIP_EXT.has(f.get_extension()):
			out.append(prefix.path_join(f) if prefix != "" else f)
	for d: String in DirAccess.get_directories_at(here):
		if not SKIP_NAMES.has(d) and not d.begins_with("."):
			out.append_array(files_in(folder, prefix.path_join(d) if prefix != "" else d))
	return out
