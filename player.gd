extends CharacterBody2D
class_name Player

@export var speed: float = 140.0
@export var max_hp: int = 100
var hp: int
@export var atk: int = 10
var coins: int = 0
var xp: int = 0
var level: int = 1
var reputation: int = 0
var weapon: String = "Bare Hands"
var inventory: Array = []
var class_name_str: String = "swordsman"

signal attacked(enemy_id)
signal died()
signal level_up(new_level)

func _ready() -> void:
    hp = max_hp
    set_physics_process(true)
    # set sprite based on class file if exists
    if has_method("apply_selected_class"):
        apply_selected_class(class_name_str)

func apply_selected_class(cls: String) -> void:
    class_name_str = cls
    match cls:
        "swordsman":
            max_hp = 140; hp = max_hp; atk = 12; speed = 140
        "archer":
            max_hp = 110; hp = max_hp; atk = 11; speed = 160
        "mage":
            max_hp = 90; hp = max_hp; atk = 16; speed = 130
        "assassin":
            max_hp = 80; hp = max_hp; atk = 20; speed = 200
        "tank":
            max_hp = 200; hp = max_hp; atk = 8; speed = 110
        _:
            max_hp = 100; hp = max_hp; atk = 10
    # set sprite texture
    var sprite_node = $Sprite if has_node("Sprite") else null
    if sprite_node:
        var tex_path = "res://assets/pixel/characters/%s_down.png".sprintf(cls)
        if ResourceLoader.exists(tex_path):
            sprite_node.texture = load(tex_path)

func _physics_process(delta: float) -> void:
    var input_vec := Vector2.ZERO
    input_vec.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
    input_vec.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
    if input_vec.length() > 0:
        input_vec = input_vec.normalized()
    velocity = input_vec * speed
    move_and_slide()

    if Input.is_action_just_pressed("attack"):
        attack()
    if Input.is_action_just_pressed("interact"):
        interact()

func attack() -> void:
    emit_signal("attacked", get_instance_id())
    # simple melee: damage nearest enemy within range
    var enemies = get_tree().get_nodes_in_group("Enemies")
    var closest = null
    var min_d = 99999.0
    for e in enemies:
        if not is_instance_valid(e): continue
        var d = global_position.distance_to(e.global_position)
        if d < 48 and d < min_d:
            min_d = d; closest = e
    if closest:
        var dmg = int(atk)
        if closest.has_method("take_damage"):
            closest.take_damage(dmg)
            # play sound if exists
            if get_node_or_null("/root/AudioBus") == null:
                # simple audio using AudioStreamPlayer2D if exists in scene
                var ap = get_node_or_null("../AudioPlayer") or get_node_or_null("AudioPlayer") or null
                if ap and ap is AudioStreamPlayer2D:
                    ap.play()
    else:
        # no enemy in range
        pass

func interact() -> void:
    # check for NPCs in proximity
    var areas = get_overlapping_areas() if has_method("get_overlapping_areas") else []
    # fallback: find NPC nodes within distance
    var npcs = get_tree().get_nodes_in_group("NPCs")
    for n in npcs:
        if not is_instance_valid(n): continue
        if global_position.distance_to(n.global_position) < 48:
            if n.has_method("talk"):
                n.talk(self)
            return

func add_coins(amount: int) -> void:
    coins += amount

func add_xp(amount: int) -> void:
    xp += amount
    var need = xp_to_next_level(level)
    if xp >= need:
        xp -= need; level += 1; emit_signal("level_up", level)

func xp_to_next_level(lvl: int) -> int:
    return 100 + (lvl - 1) * 50
