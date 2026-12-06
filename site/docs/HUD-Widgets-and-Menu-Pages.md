# HUD Widgets and Menu Pages

`add_hud_widget(key, scene, corner)` puts a Control of the mod's on the HUD: `"top_left"`, `"top_center"`,
`"top_right"`, `"bottom_left"` or `"bottom_right"`. It hides with the HUD in conversations and scenes, and is made
again with each level's HUD. `add_menu_tab(title, scene)` adds a page to the game menu, its tab after Map, with Q and E
(or the bumpers) turning to it like the others; a Control with `page_opened()` hears each opening. `scene` is a
PackedScene, a scene's path in the mod, or a function returning a Control. `modding/examples/field_notes`.
