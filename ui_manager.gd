extends Control
class_name UIManager

@onready var hp_bar = $HPBar if has_node("HPBar") else null
@onready var coins_label = $CoinsLabel if has_node("CoinsLabel") else null
@onready var xp_label = $XPLabel if has_node("XPLabel") else null

var player_ref = null

func _ready() -> void:
    # try find player in tree
    var players = get_tree().get_nodes_in_group("Players")
    if players.size() > 0:
        player_ref = players[0]

func _process(delta: float) -> void:
    if player_ref and is_instance_valid(player_ref):
        update_player_ui(player_ref)

func update_player_ui(player) -> void:
    if hp_bar:
        if player.max_hp > 0:
            hp_bar.value = float(player.hp) / float(player.max_hp) * 100.0
    if coins_label:
        coins_label.text = str(player.coins)
    if xp_label:
        xp_label.text = str(player.xp) + " / " + str(xp_to_next_level(player.level))

func xp_to_next_level(lvl: int) -> int:
    return 100 + (lvl - 1) * 50
