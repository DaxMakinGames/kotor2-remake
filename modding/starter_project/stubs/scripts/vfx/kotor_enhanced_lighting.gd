# A stub of the game's scripts/vfx/kotor_enhanced_lighting.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorEnhancedLighting
const SHINE_SHADER := """
shader_type spatial;
render_mode blend_add, depth_draw_never, cull_back, specular_schlick_ggx, fog_disabled;
uniform sampler2D albedo_tex : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform vec2 uv_scale = vec2(1.0);
uniform vec2 uv_offset = vec2(0.0);
uniform float glint = 0.3;           // how strongly lights glint off the surface
uniform float shininess = 140.0;     // how tight the glint is: a bright point, not a pool of colour

void fragment() {
	vec3 c = texture(albedo_tex, UV * uv_scale + uv_offset).rgb;
	float lum = dot(c, vec3(0.3, 0.59, 0.11));
	ALBEDO = vec3(0.0);
	METALLIC = 0.0;
	SPECULAR = 0.6;
	ROUGHNESS = mix(0.8, 0.28, smoothstep(0.15, 0.7, lum));    // bright metal shines, dark grime doesn't
}

void light() {
	vec3 h = normalize(VIEW + LIGHT);
	float shine = pow(max(dot(NORMAL, h), 0.0), shininess) * (1.0 - ROUGHNESS) * (1.0 - ROUGHNESS);
	SPECULAR_LIGHT += LIGHT_COLOR * ATTENUATION * shine * glint;
}
"""
const FOG_DENSITY := [0.0, 0.006, 0.011]        # by Effects quality: Low none, Medium, High
const FOG_ALBEDO := Color(0.78, 0.82, 0.9)
const PROBE_INTENSITY := 0.7
const MAX_PROBES := 96
static func on() -> bool:
	return false
static func bounce() -> bool:
	return false
const BOUNCE_ENERGY := 1.0
const BOUNCE_LAMPS := 0.5         # the lamps' light is in the bakes already: what they add live is a touch on top
static func apply_env(env: Environment) -> void:
	pass
static func apply_level(level: Node) -> void:
	pass
const LIVE_SHADER = null
const DUST_NAME := &"AirDust"
