#!/usr/bin/env python3
"""A new level for a mod, ready to walk around in, to build your own from (MODDING.md, "New levels and planets").

    python3 tools/new_mod_level.py <mod folder> <level> ["Planet: Place"]

Writes <mod folder>/levels/<level>/ in the game's level format, read straight from the mod (no import):
  <level>a.glb       the room: a floor, four walls and a lit stage in the middle (replace it with your own model)
  rooms.json         the rooms and where each goes ([x, y, z], the game's coordinates: z is up)
  walkmesh.json      where characters can walk: each room's floor as triangles, the game's coordinates
  materials.json     {} : every mesh keeps its own material. List a mesh here to give it one of the game's textures
  lighting.tscn      the level's lights and its ambient light
  entry.json         where you arrive, which way you face, and the level's name
  instances.json     waypoints (places to arrive at, or put a character): one called <LEVEL>_STAGE
  templates.json     doors, placeables, creatures and triggers placed in it (empty)
  scripts.json       its scripts (none)
and planet.png in the mod folder, a picture for the galaxy map. Level names are up to 16 letters and digits; start
yours with something of your own ("mymod01") so it can't meet the game's or another mod's.
Coordinates: the game's level files are z-up (x east, y north); the glTF room is y-up, as glTF always is.
"""
import json
import math
import re
import struct
import sys
import zlib
from pathlib import Path

ROOM = 20.0         # metres across
WALL = 4.0          # metres high
STAGE = 3.0         # the stage's radius


def box(x0, y0, z0, x1, y1, z1):
    """a box's faces outward: [(positions, normal)] for each side, two triangles each"""
    sides = [
        ([(x0, y1, z0), (x0, y1, z1), (x1, y1, z1), (x1, y1, z0)], (0, 1, 0)),
        ([(x0, y0, z0), (x1, y0, z0), (x1, y0, z1), (x0, y0, z1)], (0, -1, 0)),
        ([(x1, y0, z0), (x1, y1, z0), (x1, y1, z1), (x1, y0, z1)], (1, 0, 0)),
        ([(x0, y0, z1), (x0, y1, z1), (x0, y1, z0), (x0, y0, z0)], (-1, 0, 0)),
        ([(x0, y0, z1), (x1, y0, z1), (x1, y1, z1), (x0, y1, z1)], (0, 0, 1)),
        ([(x1, y0, z0), (x0, y0, z0), (x0, y1, z0), (x1, y1, z0)], (0, 0, -1)),
    ]
    return sides


def disc(radius, y, n=40):
    out = []
    for i in range(n):
        a0, a1 = 2 * math.pi * i / n, 2 * math.pi * (i + 1) / n
        out.append(([(0, y, 0), (radius * math.cos(a0), y, -radius * math.sin(a0)), (radius * math.cos(a1), y, -radius * math.sin(a1))], (0, 1, 0)))
    return out


def mesh_of(quads_and_tris):
    pos, nor, idx = [], [], []
    for corners, n in quads_and_tris:
        base = len(pos)
        pos += corners
        nor += [n] * len(corners)
        idx += [base, base + 1, base + 2] + ([base, base + 2, base + 3] if len(corners) == 4 else [])
    return pos, nor, idx


def write_glb(path, meshes):
    """meshes: [(name, (positions, normals, indices), material)], material: (r, g, b, emission strength)"""
    blob = bytearray()
    views, accessors, gl_meshes, nodes, materials = [], [], [], [], []

    def add(data, target, comp, count, kind, lo=None, hi=None):
        while len(blob) % 4:
            blob.append(0)
        views.append({"buffer": 0, "byteOffset": len(blob), "byteLength": len(data), "target": target})
        blob.extend(data)
        acc = {"bufferView": len(views) - 1, "componentType": comp, "count": count, "type": kind}
        if lo is not None:
            acc["min"], acc["max"] = lo, hi
        accessors.append(acc)
        return len(accessors) - 1

    for name, (pos, nor, idx), (r, g, b, glow) in meshes:
        lo = [min(p[i] for p in pos) for i in range(3)]
        hi = [max(p[i] for p in pos) for i in range(3)]
        p = add(b"".join(struct.pack("<3f", *v) for v in pos), 34962, 5126, len(pos), "VEC3", lo, hi)
        n = add(b"".join(struct.pack("<3f", *v) for v in nor), 34962, 5126, len(nor), "VEC3")
        i = add(b"".join(struct.pack("<I", v) for v in idx), 34963, 5125, len(idx), "SCALAR")
        mat = {"name": name, "pbrMetallicRoughness": {"baseColorFactor": [r, g, b, 1.0], "metallicFactor": 0.1, "roughnessFactor": 0.7}}
        if glow:
            mat["emissiveFactor"] = [r * glow, g * glow, b * glow]
        materials.append(mat)
        gl_meshes.append({"name": name, "primitives": [{"attributes": {"POSITION": p, "NORMAL": n}, "indices": i, "material": len(materials) - 1}]})
        nodes.append({"name": name, "mesh": len(gl_meshes) - 1})
    while len(blob) % 4:
        blob.append(0)
    doc = {"asset": {"version": "2.0", "generator": "new_mod_level.py"}, "scene": 0,
           "scenes": [{"nodes": list(range(len(nodes)))}], "nodes": nodes, "meshes": gl_meshes, "materials": materials,
           "accessors": accessors, "bufferViews": views, "buffers": [{"byteLength": len(blob)}]}
    text = json.dumps(doc).encode()
    text += b" " * (-len(text) % 4)
    out = struct.pack("<III", 0x46546C67, 2, 12 + 8 + len(text) + 8 + len(blob))
    out += struct.pack("<II", len(text), 0x4E4F534A) + text + struct.pack("<II", len(blob), 0x004E4942) + bytes(blob)
    path.write_bytes(out)


def write_png(path, size, pixel):
    rows = b"".join(b"\0" + b"".join(bytes(pixel(x, y)) for x in range(size)) for y in range(size))
    def chunk(kind, data):
        return struct.pack(">I", len(data)) + kind + data + struct.pack(">I", zlib.crc32(kind + data) & 0xFFFFFFFF)
    path.write_bytes(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", size, size, 8, 6, 0, 0, 0))
                     + chunk(b"IDAT", zlib.compress(rows, 9)) + chunk(b"IEND", b""))


def planet_pixel(size):
    def px(x, y):
        dx, dy = (x + 0.5) / size * 2 - 1, (y + 0.5) / size * 2 - 1
        d = math.hypot(dx, dy)
        if d > 0.96:
            return (0, 0, 0, 0)
        light = max(0.15, 1.0 - math.hypot(dx + 0.35, dy + 0.35) * 0.75)
        band = 0.85 + 0.15 * math.sin(dy * 9 + dx * 2)
        edge = min(1.0, (0.96 - d) * 30)
        return (int(150 * light * band), int(90 * light * band), int(210 * light), int(255 * edge))
    return px


def main():
    if len(sys.argv) < 3:
        print(__doc__)
        return 1
    mod = Path(sys.argv[1]).expanduser().resolve()
    level = sys.argv[2].lower()
    if not re.fullmatch(r"[a-z0-9_]{1,16}", level):
        raise SystemExit("a level's name is up to 16 letters, digits or _: %s" % level)
    shown = sys.argv[3] if len(sys.argv) > 3 else "%s: Landing Platform" % level.capitalize()
    out = mod / "levels" / level
    out.mkdir(parents=True, exist_ok=True)
    room = level + "a"
    h = ROOM / 2
    t = 0.3
    floor = mesh_of(box(-h, -0.2, -h, h, 0.0, h)[:1])
    walls = mesh_of(sum([box(-h, 0, -h - t, h, WALL, -h)[2:], box(-h, 0, h, h, WALL, h + t)[2:],
                         box(-h - t, 0, -h, -h, WALL, h)[2:], box(h, 0, -h, h + t, WALL, h)[2:]], []))
    stage = mesh_of(disc(STAGE, 0.02))
    walk = mesh_of(box(-h, -0.2, -h, h, 0.0, h)[:1])
    write_glb(out / (room + ".glb"), [("floor", floor, (0.32, 0.34, 0.4, 0)), ("walls", walls, (0.55, 0.52, 0.48, 0)),
                                     ("stage", stage, (0.42, 0.24, 0.7, 0.35))])
    # the floor, in the level file's coordinates (z up): glTF (x, y, z) is the game's (x, -z, y)
    flat = []
    for corners, _n in box(-h, -0.2, -h, h, 0.0, h)[:1]:
        for tri in ((0, 1, 2), (0, 2, 3)):
            for k in tri:
                x, y, z = corners[k]
                flat += [round(x, 3), round(-z, 3), round(y, 3)]
    (out / "walkmesh.json").write_text(json.dumps({room: flat}))
    (out / "rooms.json").write_text(json.dumps([{"model": room, "position": [0.0, 0.0, 0.0]}], indent=1))
    (out / "materials.json").write_text("{}\n")
    (out / "entry.json").write_text(json.dumps({"position": [0.0, -h + 2.0, 0.0], "direction": math.pi / 2, "name": shown}, indent=1))
    (out / "instances.json").write_text(json.dumps({"creatures": [], "doors": [], "placeables": [], "triggers": [],
        "waypoints": [{"resref": "sw_waypoint", "tag": (level + "_STAGE").upper(), "position": [0.0, 0.0, 0.0], "bearing": -math.pi / 2}]}, indent=1))
    (out / "templates.json").write_text(json.dumps({"doors": [], "placeables": [], "creatures": [], "triggers": []}, indent=1))
    (out / "scripts.json").write_text(json.dumps({"scripts": {}, "area": {}}, indent=1))
    lights = "\n".join('''[node name="Lamp%d" type="OmniLight3D" parent="." groups=["kotor_light"]]
transform = Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, %s, 3.4, %s)
light_color = Color(%s, 1)
omni_range = 12
metadata/energy = 1.2
metadata/range = 12
metadata/shadow = %s
''' % (i, x, z, c, "true" if i == 0 else "false") for i, (x, z, c) in enumerate([(0, 0, "0.8, 0.6, 1"), (-6, -6, "1, 0.95, 0.9"), (6, 6, "1, 0.95, 0.9"), (6, -6, "0.9, 0.95, 1"), (-6, 6, "0.9, 0.95, 1")]))
    (out / "lighting.tscn").write_text('''[gd_scene load_steps=2 format=3]

[sub_resource type="Environment" id="Environment_mod"]
background_mode = 1
background_color = Color(0.02, 0.02, 0.04, 1)
ambient_light_source = 2
ambient_light_color = Color(0.4, 0.4, 0.48, 1)
ambient_light_energy = 1.0

[node name="Lighting" type="Node3D"]

[node name="WorldEnvironment" type="WorldEnvironment" parent="."]
environment = SubResource("Environment_mod")

''' + lights)
    if not (mod / "planet.png").exists():
        write_png(mod / "planet.png", 128, planet_pixel(128))
    print("level %s written in %s" % (level, out))
    print('in mod.json: "levels": "levels"; go there with travel("%s") or add_planet(..., {"module": "%s", ...})' % (level, level))
    return 0


if __name__ == "__main__":
    sys.exit(main())
