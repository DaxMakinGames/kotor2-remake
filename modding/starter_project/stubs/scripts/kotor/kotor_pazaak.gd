# A stub of the game's scripts/kotor/kotor_pazaak.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorPazaak
extends RefCounted
const TARGET := 20
const TABLE := 9
const SETS := 3
const HAND := 4
const SIDE := 10
const PLAYER := 0
const OPPONENT := 1
static var last_result
static var last_side_deck: Array
var sides: Array
var turn
var starter
var set_number
var played_this_turn
var dealt
var set_winner
var winner
var opponent
var events: Array
var rng
static func card_codes() -> Dictionary:
	return {}
static func opponent_deck(row: int) -> Array:
	return []
static func owned_cards() -> Dictionary:
	return {}
static func card_item(code: String) -> String:
	return ""
static func values(code: String) -> Array:
	return []
static func face(code: String) -> String:
	return ""
static func describe(code: String) -> String:
	return ""
static func best_side_deck(have: Dictionary) -> Array:
	return []
func start(player_deck: Array, opponent_cards: Array, rng_seed := -1) -> void:
	pass
func start_set() -> void:
	pass
func total(who: int) -> int:
	return 0
func standing(who: int) -> bool:
	return false
func hand(who: int) -> Array:
	return []
func table(who: int) -> Array:
	return []
func sets(who: int) -> int:
	return 0
func name_of(who: int) -> String:
	return ""
func deal() -> Dictionary:
	return {}
func can_play(index: int) -> bool:
	return false
func total_if(who: int, code: String, value: int) -> int:
	return 0
func play(index: int, value := 0) -> bool:
	return false
func end_turn() -> void:
	pass
func stand() -> void:
	pass
func next_set() -> void:
	pass
func opponent_move() -> Dictionary:
	return {}
