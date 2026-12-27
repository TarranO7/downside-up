extends PlayerState
class_name PlayerIdle

#checks to see if a new input has happened
func handle_input(_event: InputEvent):
	get_input()

#debugging and resetting velocity
func Enter():
	if not animation_playing:
		sprite.play("idle")
	sprite.play("idle")
	player.velocity.x = 0
#	print("entered idle")


func Update(_delta):
	pass
