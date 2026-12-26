extends CharacterBody2D

#apply physics updates
func _physics_process(_delta: float) -> void:
	if not is_on_floor():
		velocity.y += 100 #gravity
	move_and_slide()
	$test.text = "Enemy velocity: " + str(velocity) #testing purposes
