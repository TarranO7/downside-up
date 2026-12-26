extends Node
class_name State
@warning_ignore("unused_signal")
signal Transitioned


#defining all the functions each state will have in the State class
func handle_input(_event: InputEvent):
	pass
	
func Enter():
	pass

func Exit():
	pass
	
func Update(_delta):
	pass
	
func Physics_Update(_delta: float):
	pass
