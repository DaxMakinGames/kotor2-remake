# A stub of the game's scripts/ui/kotor_bark_bubble.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorBarkBubble
extends CanvasLayer
const LAYER := 38
const OVER_HEAD := 0.45                # metres above the face
const EDGE := 24.0
const FADE := 0.25
const MAX_WIDTH := 420.0
const GROUP := &"bark_bubbles"
static func say(who: Node3D, text: String) -> void:
	pass
static func seconds_for(text: String) -> float:
	return 0.0
