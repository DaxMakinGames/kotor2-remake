# Characters and Scenes

A mod can add characters of its own, give them a model, voice and conversation, and play out a scene with them: the
camera on them, lines spoken, animations, and the controls held until it's over. The Starlight Club example
(`modding/examples/starlight_club`) does all of it: a singer who dances on a stage when you ask her to.

## A character

```gdscript
extends KotorMod

func _mod_ready() -> void:
    add_character("singer", {
        "name": "Vex Tallon",            # what she's called on screen
        "appearance": 47,                # the game's appearance she starts from: her skeleton, animations and walk
        "conversation": "mod_singer",    # your conversation (conversations folder) or one of the game's
        "faction": "friendly",           # "friendly", "neutral", "hostile", or the game's faction number
        "tag": "VEX_TALLON",             # for get_objects, give_conversation and scripts
    })
    on(&"level_loaded", func(module):
        if module == "207tel":
            spawn_character("singer", "WP_CANTINA_STAGE"))   # a waypoint's tag, a Vector3, a node, or null
```

`spawn_character` returns her node. Do it from `level_loaded` to have her there on every visit.

### Her own model

Put `.glb` files in your mod's `models` folder and name them in `body` and `head` (the file name, without `.glb`):

```gdscript
add_character("singer", {"name": "Vex Tallon", "appearance": 47, "body": "vex_body", "head": "vex_head"})
```

- **Start from the game's model** of the appearance you chose (its body and head), so the skeleton matches. Keep its
  bone names, or the game's animations won't fit. Reshape it, retexture it, add to it.
- **Textures**: a mesh keeps its own material, or name one of the game's textures (or one in your `textures` folder)
  with `body_texture` and `head_texture`.
- The game's own model of that appearance isn't changed: only your character wears yours. To change everyone who
  wears a model, replace it by name instead (`models` folder, the game's file name).

## Voice lines

Put recordings in your mod's `sounds` folder (`.ogg`, `.wav` or `.mp3`) with names of your own (`vex_01.ogg`).

- **In a conversation**, a line plays one with `Kotor.on_line(-1, "", "", "vex_01", ...)`, as the game's lines do.
- **In a scene**, `await say(vex, "This one's for you.", "vex_01")`.

The mouth moves with the voice's loudness. Leave the voice out and the line shows over their head for long enough to
read.

## A scene

A scene is a function you `await` through. It usually starts when a conversation ends, so the conversation's camera
and the scene's don't fight:

```gdscript
var _show_asked := false

func _mod_ready() -> void:
    add_conversation_action("singer_show", func(_params, _owner): _show_asked = true)
    on(&"conversation_ended", func(conv):
        if conv == "mod_singer" and _show_asked:
            _show_asked = false
            _show())

func _show() -> void:
    var vex: Node3D = Kotor.get_objects("VEX_TALLON")[0]
    begin_scene()                       # the controls are held
    show(vex)                           # the camera on her face
    await say(vex, "This one's for you. Don't blink.", "vex_01")
    show(vex, 5.5, true)                # the whole of her
    play_animation(vex, "dance", 6.0)   # one of the game's animations, for 6 seconds
    await wait(6.0)
    play_animation(vex, "dance1", 5.0)
    await wait(5.0)
    await say(vex, "Thank you, thank you.")
    end_scene()                         # the controls and the camera are yours again
```

Also: `walk_to(who, where, run)`, `face(who, target)` and `await fade(true)` / `await fade(false)`.

**Animations** are the game's by name: `pause1` (standing), `tlknorm` (talking), `greeting`, `bow`, `salute`,
`victory`, `taunt`, `meditate`, `sit`, `dance`, `dance1`... or any your body's model has. `seconds = -1` plays one until something else is asked of them.

## Someone the game already has

To change a character the game places, find them by tag, and use the same functions on them:
`give_conversation(tag, conv)`, `play_animation(Kotor.get_objects(tag)[0], "dance", -1)`. To change their model for
everyone, replace it by name.
