# A stub of the game's scripts/kotor/kotor_interactor.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
extends Node
class_name KotorInteractor
const DEBUG := true
var facing_weight
var refresh_interval
var switch_margin
static var focus: Node3D            # what the player's about to use, for their head to look at (KotorHeadTurn)
