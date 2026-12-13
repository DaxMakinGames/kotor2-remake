# A stub of the game's scripts/kotor/kotor_power_effects.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorPowerEffects
extends RefCounted
const KINDS := {               # a piece's kind -> the game's effect and whether it's timed
	"damage": ["damage", false], "heal": ["heal", false], "force_heal": ["heal_force", false],
	"stun": ["stun", true], "paralyze": ["paralyze", true], "knockdown": ["force_push", false],
	"attack": ["attack_increase", true], "defense": ["ac", true], "damage_bonus": ["damage_increase", true],
	"saves": ["saves", true], "speed": ["movement_speed_increase", true], "slow": ["movement_speed_decrease", true],
	"poison": ["poison", true], "regenerate": ["regenerate", true], "shield": ["temp_hp", true],
}
const DAMAGE_TYPES := {"physical": 0, "energy": 2048, "fire": 64, "cold": 32, "electrical": 128, "sonic": 1024,
		"ion": 2048, "dark_side": 256, "light_side": 512}
const SAVES := {"fortitude": 0, "reflex": 1, "will": 2}
class Caster extends RefCounted:             # what _apply_effect asks of the script running it
	var self_object: Variant
static func run(id: int, power: Dictionary, caster: Node3D, target: Node3D) -> bool:
	return false
static func apply_piece(piece: Dictionary, caster: Node3D, target: Node3D) -> void:
	pass
static func roll(dice: String) -> int:
	return 0
