extends Area2D
class_name NPC

@export var npc_id: String = ""
@export var npc_name: String = "NPC"
@export var dialogue: Array = []
@export var quest_data: Dictionary = {} # {id:, title:, desc:, reward_coins:, reward_xp:, reward_rep:}

signal talked(player_id)

func _ready() -> void:
    add_to_group("NPCs")

func talk(player) -> void:
    # simple default talk behavior: print to console and award quest if any
    if quest_data and not quest_data.get("completed", false) and player:
        if player.has_method("add_coins"):
            player.add_coins(int(quest_data.get("reward_coins", 0)))
        if player.has_method("add_xp"):
            player.add_xp(int(quest_data.get("reward_xp", 0)))
        player.reputation += int(quest_data.get("reward_rep", 0))
        quest_data["completed"] = true
    emit_signal("talked", player.get_instance_id() if player else -1)
