extends PlayerState
class_name PlayerJump

@export var jump_height = 800

#checks to see if a new input has happened
func handle_input(_event: InputEvent):
	get_input()
	
func Physics_Update(_delta: float):
	if (gravity.gravitydir == 1 and player.is_on_floor()) or (gravity.gravitydir == -1 and player.is_on_ceiling()):
		player.velocity.y = -jump_height * gravity.gravitydir
	if Input.is_action_pressed("left"):
		player.velocity.x = -movement_speed
		sprite.flip_h = true
	elif Input.is_action_pressed("right"):
		player.velocity.x = movement_speed
		sprite.flip_h = false
	else:
		player.velocity.x = 0
	
#debugging
func Enter():
	sprite.play("jump")
#	print("Entered run")


func _on_sprite_2d_animation_finished() -> void:
	animation_playing = false
