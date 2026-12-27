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
	if player.is_on_floor():
		sprite.play("run")

#	print("Entered run")
	
func Update(_delta):
	if not animation_playing and player.is_on_floor() or player.is_on_ceiling():
		sprite.play("run")
