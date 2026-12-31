extends Node2D

@onready var level1 = $level1
@onready var level2 = $level2
@onready var level3 = $level3
@onready var level4 = $level4
@onready var level5 = $level5


func _on_level_1_pressed() -> void:
	var main = get_tree().current_scene
	queue_free() #remove menu from tree
	var level = load("res://scenes/Level1.tscn").instantiate()
	main.add_child(level) #add level 1 to the empty tree


func _on_level_2_pressed() -> void:
	pass # Replace with function body.


func _on_level_3_pressed() -> void:
	pass # Replace with function body.


func _on_level_4_pressed() -> void:
	pass # Replace with function body.


func _on_level_5_pressed() -> void:
	pass # Replace with function body.

func is_unlocked(level : int) -> bool:
	if level in playerglobs.unlocked_levels:
		return true
	else:
		return false


func _on_back_pressed() -> void:
	var main = get_tree().current_scene
	var menu = load("res://scenes/menu.tscn").instantiate()
	queue_free()
	main.add_child(menu)
	
