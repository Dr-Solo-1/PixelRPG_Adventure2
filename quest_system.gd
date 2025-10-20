extends Node
class_name QuestSystem

var quests: Dictionary = {}

func add_quest(qdata: Dictionary) -> void:
    quests[qdata.id] = qdata

func complete_quest(qid: String, player: Node) -> void:
    if quests.has(qid):
        var q = quests[qid]
        q["completed"] = true
        if player and player.has_method("add_coins"):
            player.add_coins(int(q.get("reward_coins", 0)))
        if player and player.has_method("add_xp"):
            player.add_xp(int(q.get("reward_xp", 0)))
        if player:
            player.reputation += int(q.get("reward_rep", 0))
