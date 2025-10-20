extends Node2D

@export var tile_texture: Texture2D
@export var tile_size: int = 32
@export var map_w: int = 25
@export var map_h: int = 17

func _ready() -> void:
    # draw simple tiled floor using tileset image (3 tiles horizontally)
    if tile_texture == null:
        if ResourceLoader.exists("res://assets/pixel/tilesets/tileset.png"):
            tile_texture = load("res://assets/pixel/tilesets/tileset.png")
    var tile_w = tile_size; var tile_h = tile_size
    for y in range(map_h):
        for x in range(map_w):
            var s = Sprite2D.new()
            s.texture = tile_texture
            s.region_enabled = true
            # choose tile index based on simple pattern
            var tile_idx = (x+y) % 3
            s.region_rect = Rect2(tile_idx * tile_w, 0, tile_w, tile_h)
            s.position = Vector2(x*tile_w + tile_w/2, y*tile_h + tile_h/2)
            add_child(s)
    # spawn player from Player.tscn
    var sel = {"selected_class":"swordsman"}
    var f = File.new()
    if f.file_exists("user://selection.json"):
        f.open("user://selection.json", File.READ)
        var txt = f.get_as_text(); f.close()
        sel = parse_json(txt) if txt != "" else sel
    var player_scene = load("res://scenes/Player.tscn").instantiate()
    add_child(player_scene)
    player_scene.name = "Player1"
    player_scene.position = Vector2(160,160)
    # tag as player group
    player_scene.add_to_group("Players")
    # apply selected class
    if player_scene.has_method("apply_selected_class"):
        player_scene.apply_selected_class(str(sel.get("selected_class","swordsman")))

    # spawn an enemy for demo
    var e = load("res://scenes/Enemy.tscn").instantiate()
    e.position = Vector2(360,160)
    add_child(e)

    # spawn NPC
    var n = load("res://scenes/NPC.tscn").instantiate()
    n.position = Vector2(220,240)
    # simple quest data
    n.quest_data = {"id":"q_demo","title":"Help Miller","desc":"Talk to Miller","reward_coins":30,"reward_xp":10,"reward_rep":5}
    add_child(n)

    # UI
    var ui = load("res://ui/ui.tscn").instantiate()
    add_child(ui)
    # audio player for attack sound (optional)
    var ap = AudioStreamPlayer2D.new()
    if ResourceLoader.exists("res://assets/music/attack.wav"):
        ap.stream = load("res://assets/music/attack.wav")
    ap.name = "AudioPlayer"
    add_child(ap)
