# A stub of the game's scripts/vfx/kotor_vfx.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorVfx
const AMBER := Color(1.0, 0.72, 0.3)
const ELECTRIC := Color(0.55, 0.8, 1.0)
const BOLT := Color(1.0, 0.25, 0.15)
const BOLT_SPEED := 45.0
const SHIELD_COLOR := Color(0.35, 0.65, 1.0)
const SHIELD_FADE := 0.25
const FLASH_SECONDS := 0.3
const SHELL_NAME := &"ShieldShell"
const SIGHT_NAME := &"SightGlow"
const LOOT_NAME := &"LootGlow"
const CLASHES = null
const MUZZLES = null
const BOLTS = null
const THUD = null
const EXPLOSION = null
const SHIELD_SPARKS = null
const FORCE_GLOW = null
const FORCE_BUFF = null
const BUFF_REACH := 20.0             # a party power's glow shows on the party members this near the caster
const PUFF = null
const GRENADE = null
const FIRE = null
const FIREBALL = null
const SMOKE = null
const MIST = null
const HOLOGRAM_LIGHT = null
const AMBIENT = null
const SHIELD_SHADER = null
const SIGHT_SHADER = null
const HOLOGRAM_SHADER = null
const HOLOGRAM_DEPTH_SHADER = null
const LOOT_SHADER = null
const AURA_SHADER = null
const HAZE_SHADER = null
const SOFT_DOT = null
static func clash(pos: Vector3, facing := Vector3.UP, color := AMBER) -> void:
	pass
const BLOOD := {"R": Color(0.75, 0.08, 0.06), "G": Color(0.3, 0.7, 0.15), "Y": Color(0.85, 0.75, 0.2), "W": Color(0.9, 0.9, 0.85)}
static func body_hit(pos: Vector3, facing: Vector3, blood: String) -> void:
	pass
static func saber_clash(pos: Vector3, facing: Vector3, one: Node, other: Node) -> void:
	pass
static func deflect(victim: Node3D, from: Vector3, color := BOLT) -> void:
	pass
static func saber_color(who: Node) -> Color:
	return Color()
static func thud(pos: Vector3, facing := Vector3.UP) -> void:
	pass
static func bolt(from: Vector3, to: Vector3, hits := true, color := BOLT, style := {}) -> void:
	pass
static func shot(from: Vector3, to: Vector3, hits: bool, style: Dictionary) -> void:
	pass
static func explosion(pos: Vector3, kind := "") -> void:
	pass
const GAS_COLOR := Color(0.42, 0.55, 0.28)
const GAS_PUFFS := 4                  # one after another, so the cloud hangs about as the gas does its work
const GAS_EVERY := 0.6
static func gas_cloud(at: Vector3) -> void:
	pass
static func lobbed(from: Vector3, to: Vector3, seconds: float) -> void:
	pass
static func fire(parent: Node3D, offset := Vector3.ZERO, scale := 1.0, seconds := 0.0) -> Node3D:
	return null
static func shield_up(who: Node3D, seconds := 0.0) -> void:
	pass
static func shield_down(who: Node3D) -> void:
	pass
static func loot_glow(who: Node3D) -> void:
	pass
static func loot_glow_off(who: Node3D) -> void:
	pass
static func make_hologram(who: Node3D) -> void:
	pass
const HOLOGRAM_TALL := 2.1          # metres drawn above the feet: room for a tall figure's head
const HOLOGRAM_ON := 0.7            # seconds to draw the figure, feet to head, as a recording starts
const HOLOGRAM_OFF := 0.6           # and to lose it, head to feet, through static, as it ends
static func hologram_off(mats: Array, feet: float, tree: SceneTree) -> Tween:
	return null
static func hologram_glitch(who: Node3D, strength := 0.6, seconds := 0.35) -> void:
	pass
static func force_sight_on(who: Node3D, enemy: bool) -> void:
	pass
static func force_sight_off(who: Node3D) -> void:
	pass
static func shield_flash(who: Node3D) -> void:
	pass
static func has_shield(who: Node) -> bool:
	return false
static func shield_hit(who: Node3D, at: Vector3) -> void:
	pass
static func script_effect(label: String, at: Vector3, on: Node3D = null) -> void:
	pass
static func fade(n: Node3D, from: float, to: float, seconds: float) -> void:
	pass
static func shake(camera: Camera3D, strength: float, seconds: float) -> void:
	pass
static func place_ambient(root: Node3D, model: String) -> void:
	pass
const FORCE_LIGHT := Color(0.45, 0.72, 1.0)
const FORCE_DARK := Color(0.85, 0.25, 0.75)
const FORCE_NEUTRAL := Color(1.0, 0.88, 0.6)
static func force_color(side: String) -> Color:
	return Color()
static func enhanced_force() -> bool:
	return false
static func enhanced() -> bool:
	return false
static func quality() -> int:
	return 0
static func force_light(at: Vector3, color: Color, energy := 3.0, seconds := 0.55) -> void:
	pass
static func shockwave(at: Vector3, color: Color, reach := 2.6, seconds := 0.5) -> void:
	pass
static func arc(from: Vector3, to: Vector3, color: Color, seconds := 0.45, look := "fx_lightning") -> void:
	pass
const FX_DIR := "res://import/kotor/fx/"
const BEAM_LOOKS := {"LIGHTNING": "fx_lightning", "STORM_ARC": "fx_lightning", "SHOCK": "fx_lightning",
		"DRAIN": "fx_drain", "DEATH_FIELD": "fx_drain", "COLD_RAY": "fx_beam01", "ION_RAY": "fx_beam02",
		"DROID": "fx_beam02", "STUN_RAY": "fx_beam03"}
static func beam_look(label: String) -> String:
	return ""
static func beam_texture(look: String) -> Texture2D:
	return null
static func beam(from: Vector3, to: Vector3, label: String, seconds := 0.6) -> bool:
	return false
const POWER_STYLES := [
	["heal", Color(0.55, 1.0, 0.65), "rise"], ["revitalize", Color(0.75, 1.0, 0.55), "rise"],
	["valor", Color(1.0, 0.82, 0.35), "ring"], ["inspire", Color(1.0, 0.72, 0.4), "ring"],
	["battle meditation", Color(0.35, 0.95, 0.85), "wide"], ["speed", Color(0.95, 0.95, 0.6), "quick"],
	["armor", Color(0.45, 0.65, 1.0), "shell"], ["shield", Color(0.5, 0.8, 1.0), "shell"], ["aura", Color(0.6, 0.75, 1.0), "shell"],
	["resistance", Color(0.75, 0.55, 1.0), "shell"], ["immunity", Color(0.85, 0.65, 1.0), "shell"], ["barrier", Color(0.7, 0.85, 1.0), "shell"],
	["fury", Color(1.0, 0.25, 0.15), "ring"], ["body", Color(0.9, 0.5, 0.95), "rise"], ["enlightenment", Color(1.0, 1.0, 0.85), "wide"],
	["camouflage", Color(0.6, 0.7, 0.75), ""], ["precognition", Color(0.6, 0.9, 1.0), ""], ["breath", Color(0.75, 0.95, 1.0), "rise"],
	["lightning", Color(0.55, 0.6, 1.0), ""], ["storm", Color(0.6, 0.5, 1.0), "wide"], ["shock", Color(0.5, 0.85, 1.0), ""],
	["drain force", Color(0.4, 0.6, 1.0), ""], ["drain life", Color(1.0, 0.25, 0.3), ""], ["death field", Color(0.55, 0.95, 0.3), "wide"],
	["wave", Color(0.7, 0.85, 1.0), ""], ["scream", Color(0.95, 0.2, 0.25), ""], ["breach", Color(0.8, 0.5, 1.0), "wide"],
	["push", Color(0.65, 0.8, 1.0), ""], ["whirlwind", Color(0.75, 0.9, 0.95), "rise"], ["throw", Color(0.85, 0.9, 1.0), ""],
	["choke", Color(0.75, 0.1, 0.15), ""], ["crush", Color(0.6, 0.05, 0.1), ""], ["kill", Color(0.55, 0.0, 0.05), ""], ["wound", Color(0.85, 0.2, 0.2), ""],
	["fear", Color(0.45, 0.2, 0.6), ""], ["horror", Color(0.25, 0.45, 0.25), ""], ["insanity", Color(0.7, 0.25, 0.85), ""],
	["plague", Color(0.5, 0.8, 0.2), ""], ["affliction", Color(0.6, 0.7, 0.15), ""],
	["stasis", Color(0.7, 0.9, 1.0), ""], ["stun", Color(0.9, 0.95, 1.0), ""], ["slow", Color(0.6, 0.7, 0.85), ""],
	["droid", Color(0.45, 0.85, 1.0), ""], ["mind", Color(0.85, 0.75, 1.0), ""], ["confusion", Color(0.95, 0.7, 1.0), ""],
	["beast", Color(0.8, 0.9, 0.55), ""], ["suppression", Color(0.9, 0.9, 0.95), "wide"],
]
static func power_style(power: Dictionary) -> Array:
	return []
static func force_cast(power: Dictionary, caster: Node3D, target: Node3D) -> void:
	pass
const BUFF_SECONDS := 20.0           # the original's buffs mostly last 20 seconds: the aura stays as long
const HOLD_SECONDS := 6.0            # Stasis and Stun hold their target about this long
const FROST := Color(0.7, 0.9, 1.0)
const FORKS := [1, 2, 4]             # by Effects quality: Low, Medium, High
const LIFE_MOTES := [6, 10, 16]
const MIST_PUFFS := [14, 24, 36]
static func cast_look(power: Dictionary, caster: Node3D, target: Node3D) -> String:
	return ""
static func aura(who: Node3D, color: Color, seconds: float, frost := false) -> void:
	pass
static func aura_off(who: Node3D) -> void:
	pass
static func haze(at: Vector3, color: Color, reach := 2.4, seconds := 0.45) -> void:
	pass
static func forks(from: Vector3, to: Vector3, color: Color, seconds := 0.45) -> void:
	pass
static func crackle(who: Node3D, color: Color, seconds := 0.8) -> void:
	pass
static func draw_life(from: Node3D, to: Node3D, color: Color) -> void:
	pass
static func mist(who: Node3D, color: Color, at_throat: bool) -> void:
	pass
static func buff_targets(power: Dictionary, caster: Node3D) -> Array:
	return []
static func force_buff(who: Node3D, color: Color) -> void:
	pass
const GLOW_THRESHOLD := 0.9
const GLOW_INTENSITY := 0.95        # a touch more since the white point went to 4 (otherwise blades lost some of their halo)
const EXPOSURE := 1.25             # with AGX_WHITE, rooms come out as bright as Classic (measured with tools/light_probe on Nar Shaddaa, Peragus and Telos: 1.2 to 1.4)
const AGX_WHITE := 4.0             # the brightness drawn as white: higher keeps rooms' middle tones from washing out
const AGX_CONTRAST := 1.25         # Godot's default; lower flattens, higher deepens shadows
static func apply_post(env: Environment) -> void:
	pass
static func apply_post_all() -> void:
	pass
const BURST_GAP := 0.07           # between a repeater's bolts
const RIPPLE_RINGS := 3
const BOLT_STREAK := 2.4           # how much longer an Enhanced bolt is drawn: a streak, not a pellet
const BOLT_CORE := 3.0
const SCORCH_SECONDS := 10.0
const SCORCHES := 24               # the most scorch marks at once; the oldest goes first
static func scorch(at: Vector3, normal: Vector3, size: float) -> void:
	pass
const BLASTS := {               # resref word -> [fire color, smoke color, ring]
	"frag": [Color(1.0, 0.6, 0.25), Color(0.27, 0.25, 0.24), true],
	"therml": [Color(1.0, 0.55, 0.2), Color(0.24, 0.22, 0.21), true],
	"fire": [Color(1.0, 0.45, 0.15), Color(0.22, 0.19, 0.17), false],
	"plasma": [Color(0.75, 0.35, 1.0), Color(0.26, 0.21, 0.31), true],
	"ion": [Color(0.45, 0.75, 1.0), Color(0.24, 0.28, 0.33), true],
	"stun": [Color(0.75, 0.9, 1.0), Color(0.3, 0.31, 0.35), true],
	"sonic": [Color(0.9, 0.9, 1.0), Color(0.3, 0.3, 0.33), true],
	"cryob": [Color(0.7, 0.9, 1.0), Color(0.75, 0.85, 0.92), true],
	"poisn": [Color(0.55, 0.9, 0.35), Color(0.35, 0.5, 0.25), false],
	"adhsv": [Color(1.0, 0.8, 0.35), Color(0.5, 0.42, 0.25), false],
}
static func blast_look(kind: String) -> Array:
	return []
static func fireball(at: Vector3, color: Color) -> void:
	pass
static func smoke(at: Vector3, color: Color, size := 1.0) -> void:
	pass
const HIT_FLASH_SECONDS := 0.18
const HIT_FLASH_SHADER = null
static func body_meshes(who: Node3D) -> Array:
	return []
static func hit_flash(who: Node3D, tint := Color(1.0, 0.85, 0.75), seconds := HIT_FLASH_SECONDS) -> void:
	pass
