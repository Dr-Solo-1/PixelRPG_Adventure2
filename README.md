# PixelRPG_Adventure - Godot 4 Starter Project

This is a starter scaffold for the Pixel RPG Adventure game (Top-down, Pixel Art) built for Godot 4.
It includes:
- Basic scenes (Main Menu, Character Select, Village, Forest, Ruins)
- Starter scripts: player, enemy, npc, quest_system, ui_manager
- Placeholder pixel art assets (32x32)
- Simple sound effects and short background loops (WAV)
- Project structure ready to import into Godot 4

## How to use
1. Download the ZIP and extract.
2. Open Godot 4, choose **Import** or **Open Existing Project** and select the extracted folder.
3. Open scenes in `scenes/` and hook up sprites/textures in the editor (AnimatedSprite2D, TileMap).
4. Assign scripts to nodes where indicated and set up InputMap:
   - ui_up: W, Up
   - ui_down: S, Down
   - ui_left: A, Left
   - ui_right: D, Right
   - attack: Z
   - interact: X
   - open_shop: E

## Notes
- The assets are placeholders I generated to match the agreed-on pixel art style. Replace them with your own if you want.
- Scripts are minimal scaffolds and need to be wired to the node tree in Godot (connect signals, assign scenes as PackedScenes, etc.).
- Save data path: `data/save_data.json`

## License
You can use and modify this scaffold as you wish. Recommended license: MIT.

