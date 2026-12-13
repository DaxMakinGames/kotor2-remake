# A stub of the game's scripts/kotor/kotor_gestures.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorGestures
const TALK := "tlknorm"
const OPENERS := {
	"yes": "nodyes", "yeah": "nodyes", "of course": "nodyes", "indeed": "nodyes", "agreed": "nodyes", "very well": "nodyes",
	"certainly": "nodyes", "right.": "nodyes", "fine.": "nodyes", "exactly": "nodyes", "i will": "nodyes", "aye": "nodyes",
	"no.": "nodno", "no,": "nodno", "no!": "nodno", "never": "nodno", "not ": "nodno", "i won't": "nodno", "i can't": "nodno",
	"nope": "nodno", "absolutely not": "nodno",
	"i don't know": "shrug", "who knows": "shrug", "perhaps": "shrug", "maybe": "shrug", "i suppose": "shrug",
	"hard to say": "shrug", "i'm not sure": "shrug", "whatever": "rolleyes",
	"hello": "greeting", "greetings": "greeting", "welcome": "greeting", "well met": "greeting",
}
const TONES := [
	["tlklaugh", ["haha", "ha ha", "heh", "*laugh", "<laugh", "hah!"]],
	["tlkplead", ["please", "i beg", "help me", "you have to", "you must help", "mercy", "spare me"]],
	["tlksad", ["sorry", "dead", "died", "lost", "alone", "grief", "mourn", "i miss", "forgive"]],
	["tlkforce", ["!", "now!", "enough", "silence", "how dare", "you will"]],
]
static func for_line(text: String, anim: AnimationPlayer = null) -> Dictionary:
	return {}
