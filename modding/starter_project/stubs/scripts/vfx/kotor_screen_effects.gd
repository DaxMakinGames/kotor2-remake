# A stub of the game's scripts/vfx/kotor_screen_effects.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorScreenEffects
extends Node
const LOOKS := {
	&"gas_haze": "res://scenes/vfx/screen/gas_haze.tres",
	&"force_speed": "res://scenes/vfx/screen/force_speed.tres",
	&"stun": "res://scenes/vfx/screen/stun.tres",
	&"fear": "res://scenes/vfx/screen/fear.tres",
	&"valor": "res://scenes/vfx/screen/valor.tres",
	&"dark_side": "res://scenes/vfx/screen/dark_side.tres",
}
const GAS_GROUP := &"poison_gas"
const GAS_REACH := 4.5            # metres from a gas cloud's middle where its haze is full; it fades out over as much again
const STUN_KINDS := ["stun", "paralyze", "sleep", "droid_stun"]
const FEAR_KINDS := ["horrified"]
const SPEED_KINDS := ["movement_speed_increase", "haste"]
const VALOR_NAMES := ["valor", "inspire"]
const CHECK_EVERY := 0.2
var compositor
static func ensure(tree: SceneTree) -> KotorScreenEffects:
	return null
func attach() -> void:
	pass
func strength_of(key: StringName) -> float:
	return 0.0
