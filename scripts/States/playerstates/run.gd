extends PlayerState
class_name PlayerRun

#checks to see if a new input has happened
func handle_input(_event: InputEvent):
	get_input()
#updates movement
func Physics_Update(_delta: float):
	if Input.is_action_pressed("jump"):
		Transitioned.emit(self, "PlayerJump")
	if Input.is_action_pressed("left"):
		sprite.flip_h = true
		player.velocity.x = -movement_speed 
	if Input.is_action_pressed("right"):
		sprite.flip_h = false
		player.velocity.x = movement_speed

#debugging
func Enter():
	sprite.play("run")
#	print("Entered run")
	
func Update(_delta):
	pass
