# A stub of the game's scripts/vfx/kotor_saber_trail.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorSaberTrail
extends MeshInstance3D
const KEEP := 0.14                 # seconds of swing that stay visible
const MIN_SPEED := 4.5             # metres per second at the tip before a trail shows
const ALPHA := 0.55
const CORE := 0.7
const CORE_TINT := 0.3
const LIGHT_ENERGY := 0.6
const LIGHT_ATTENUATION := 0.25
const LIGHT_RANGE := 3.5
var blade: MeshInstance3D
var color
const HUM := "cb_ls_humgood"
const HUM_DB := -16.0              # held still
const HUM_SWING_DB := 9.0          # added at a full swing
const HUM_SWING_PITCH := 0.35
const FULL_SWING := 12.0           # metres per second at the tip that count as a full swing
const CORE_SHARE := 0.18           # of the original blade's width: the solid core's radius
const GLOW_SHARE := 0.55
const BLADE_SHADER := """
shader_type spatial;
render_mode unshaded, blend_add, depth_draw_never, shadows_disabled, cull_back;
uniform vec3 tint = vec3(0.4, 0.7, 1.0);
uniform float glow = 0.0;
uniform float strength = 1.0;
void fragment() {
	float facing = abs(dot(normalize(NORMAL), normalize(VIEW)));
	// the crystal's colour, deepened: the textures' colours are pale, and next to a white core they read as white
	vec3 sat = max(mix(vec3(dot(tint, vec3(0.3333))), tint, 2.2), vec3(0.0));
	sat = sat / max(max(sat.r, max(sat.g, sat.b)), 0.001);
	if (glow < 0.5) {
		// a white-hot core going to the crystal's colour at its edges, both just past the bloom's threshold, so the
		// white glows white and the edges throw the colour
		vec3 c = mix(sat * 1.8, vec3(1.5), smoothstep(0.72, 0.95, facing));
		ALBEDO = c * strength;
		ALPHA = 1.0;
	} else {
		// the halo: the crystal's colour, fullest next to the core and fading out to nothing
		ALBEDO = sat * 1.6 * strength;
		ALPHA = pow(facing, 1.6) * 0.55 * strength;
	}
}
"""
static func attach(blade_mesh: MeshInstance3D, texture: Texture2D) -> KotorSaberTrail:
	return null
func is_main() -> bool:
	return false
const SAME_BLADE := 0.06            # metres off another part's line that still counts as the same blade
func apply_settings() -> void:
	pass
func hum_db() -> float:
	return 0.0
