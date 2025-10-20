extends CharacterBody2D
class_name Enemy

@export var max_hp: int = 30
var hp: int
@export var atk: int = 5
@export var xp_reward: int = 10
@export var coin_reward: int = 10
var alive: bool = true

signal died(enemy_node)

func _ready() -> void:
    hp = max_hp
    add_to_group("Enemies")
    set_physics_process(true)

func take_damage(amount: int) -> void:
    hp -= amount
    if hp <= 0 and alive:
        alive = false
        die()

func die() -> void:
    emit_signal("died", self)
    # try to reward player (search nearest player)
    var players = get_tree().get_nodes_in_group("Players")
    if players.size() > 0:
        var p = players[0]
        if p.has_method("add_coins"):
            p.add_coins(coin_reward)
        if p.has_method("add_xp"):
            p.add_xp(xp_reward)
    queue_free()
