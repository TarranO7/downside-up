extends Node2D

func _on_play_button_pressed():
	var main = get_tree().current_scene
	queue_free() #remove menu from tree
	var level_selection = load("res://scenes/level_selection.tscn").instantiate()
	main.add_child(level_selection) #add level selection to the tree


func _on_quit_button_pressed() -> void:
	get_tree().quit()
