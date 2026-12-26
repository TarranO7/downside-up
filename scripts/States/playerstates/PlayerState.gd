extends State
class_name PlayerState

var animation_playing : bool = false
@export var sprite: AnimatedSprite2D
@export var player : CharacterBody2D
@export var movement_speed : int = 150
#Selects the next state to become the current state based on a condition
func _process(delta: float) -> void:
	if not player.is_on_floor():
		movement_speed = 300
	else:
		movement_speed = 150
	if sprite.animation == "fall":
		animation_playing = true
	else:
		animation_playing = false
func get_input():
	if Input.is_action_pressed("left") or Input.is_action_pressed("right"):
		Transitioned.emit(self, "PlayerRun")
	elif (Input.is_action_pressed("jump")) :
		Transitioned.emit(self,"PlayerJump")
	else:
		Transitioned.emit(self, "PlayerIdle")
