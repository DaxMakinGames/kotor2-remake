# Changing part of a conversation

Replacing a whole conversation (`conversations`) means two mods can't both touch it. A **patch** changes single lines,
found by their ids from the original game, and every mod's patches are laid on in load order. The ids are in the
game's `import/kotor/dialogue/<conv>.dialogue`, after `~ `: `e3` is the original's entry 3 (someone speaking), `r12`
its reply 12 (an answer you can pick). A `conversation_patches` folder holds one file per conversation, named after
it (`101atton.json`):

```json
[
  {"op": "add_reply", "in": "e5", "text": "Know any good jokes?", "to": "attons_patter_e1", "check": "attons_patter_not_asked"},
  {"op": "add_nodes", "file": "joke.dialogue"}
]
```

| Change | What it does |
|---|---|
| `set_text` `node`, `text` | New words for an entry, said by the same speaker |
| `hide_reply` `reply` (`in`) | Takes away the answers that lead to a reply: everywhere, or only in one entry |
| `add_reply` `in`, `text`, `to` (`check`, `at`) | A new answer, going to a line of the game's or one you added; offered only when `check` passes (`!check` for not) |
| `add_check` `reply`, `check` (`in`) | The answers leading to a reply are offered only when `check` passes too |
| `add_action` `node`, `action` | Runs an action (yours, `add_conversation_action`, or a game script) when the entry is reached |
| `go_to` `node`, `to` | An entry with no answers goes on somewhere else |
| `add_nodes` `text` or `file` | New lines in the conversation's own format; start their names with your mod's id |

`patch_conversation(conv, fn)` in `main.gd` does the same in code: `fn` gets a `KotorConversationPatch` with a method
for each change. A change that can't find its line is skipped and logged, and the mod checker reports it before you
share the mod. `modding/examples/attons_patter` is a working one.
