# HUD widgets and menu pages

`add_hud_widget(key, scene, corner)` puts a Control of the mod's on the HUD: `"top_left"`, `"top_center"`,
`"top_right"`, `"bottom_left"` or `"bottom_right"`. It hides with the HUD in conversations and scenes, and is made
again with each level's HUD. `add_menu_tab(title, scene)` adds a page to the game menu, its tab after Map, with Q and E
(or the bumpers) turning to it like the others; a Control with `page_opened()` hears each opening. `scene` is a
PackedScene, a scene's path in the mod, or a function returning a Control. `modding/examples/field_notes`.

`notify(title, text, color, icon, kind)` puts a card on the notification stack in the top right, beside the game's own
(experience, influence, items given, journal updates, achievements): `notify("Bounty paid", "+500 credits",
Color.GOLD, "icons/bounty.png")`. Cards of the same `kind` shown close together join into one, the newest words
showing. Like the game's, they wait out menus and conversations.

## Controller, keys and mouse on a mod's screen

A mod's page, or any screen a mod shows, works with a controller, the keys and the mouse like the game's own
(`KotorNav`): something is selected when it opens (and again where it was when it opens next), the selection
highlight follows the focus, pointing moves it, the right stick scrolls, LT and RT step a row of
`KotorUiKit.segment()` filters, and the prompt bar names A and B. Give buttons `focus_mode = FOCUS_ALL` to be part of
it. To name a screen's own buttons in the bar and have them work on every device, call
`KotorNav.actions(root, {action: [label, callable]})` on the screen's top Control, with the menus' shared actions:
`ui_secondary` (X or F), `ui_details` (Y or R), `subtab_prev`/`subtab_next` (LT/RT or Z/C), `page_prev`/`page_next`
(LB/RB or Q/E), or `ui_accept`/`ui_cancel` with only a label to rename Select and Back:

```gdscript
KotorNav.actions(self, {&"ui_secondary": ["Sell all", _sell_all], &"ui_details": ["Sort", _sort], &"ui_cancel": ["Leave"]})
```
