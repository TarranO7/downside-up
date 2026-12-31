extends Node2D


func _on_return_pressed() -> void:
	var main = get_tree().current_scene
	var menu = load("res://scenes/menu.tscn").instantiate()
	queue_free()
	main.add_child(menu)
