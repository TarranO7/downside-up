extends Node
@warning_ignore("unused_parameter")
#defining the starting state, creating a current state variable, creating an empty dictionary to store states
@export var initial_state : State
var current_state : State
var states : Dictionary = {}

#storing the states in a dictionary 
func _ready():
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.Transitioned.connect(on_child_transitioned)

#the initial state is being executed and it is set as the current state			
	if initial_state:
		initial_state.Enter()
		current_state = initial_state
		
#calls the handle_input for the current state	
func _unhandled_input(event: InputEvent) -> void:
	if current_state:
		current_state.handle_input(event)

#runs the update and physics update functions of the current state
func _process(delta):
	if current_state:
		current_state.Update(delta)
		
func _physics_process(delta):
	if current_state:
		current_state.Physics_Update(delta)

#handles what to do when states are transitioning
func on_child_transitioned(state, new_state_name):
	if state != current_state:
		return
	var new_state = states.get(new_state_name.to_lower())
	if !new_state:
		return
	if current_state:
		current_state.Exit()
	new_state.Enter()
	current_state = new_state
