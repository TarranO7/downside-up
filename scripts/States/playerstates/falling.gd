extends PlayerState
class_name PlayerFalling

#checks to see if a new input has happened
func handle_input(_event: InputEvent):
	get_input()
	
#debugging
func Enter():
	print("Entered fall")
