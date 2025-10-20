extends Control

func _on_PickClass_pressed(cls: String) -> void:
    var data = {"selected_class": cls}
    var f = File.new()
    f.open("user://selection.json", File.WRITE)
    f.store_string(to_json(data))
    f.close()
    get_tree().change_scene_to_file("res://scenes/village.tscn")
