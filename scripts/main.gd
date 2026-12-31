extends Node2D

func _ready():
	var menu = load("res://scenes/menu.tscn").instantiate()
	add_child(menu)
