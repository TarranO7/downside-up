extends CharacterBody2D
@export var initial_gravity: int = 50
@export var gravity_level : int = 1
@export var gravity_force : int = initial_gravity * gravity_level
@onready var sprite = $Sprite2D
func _physics_process(_delta: float) -> void:
	#calculate current gravity force acting on player constantly
	gravity_force = initial_gravity * gravity_level
	move_and_slide()
	#apply gravity by checking whether the ceiling or the floor is the floor and whether the player needs to fall
	if (gravity.gravitydir == 1 and not is_on_floor()) or (gravity.gravitydir == -1 and not is_on_ceiling()):
		velocity.y += gravity_force
	$test.text = "velocity: : " + str(velocity)
	#taking input and telling gravity to change using a 1 or -1 for direction
	if Input.is_action_just_pressed("increase gravity"):
		change_gravity(1)
	elif Input.is_action_just_pressed("decrease gravity"):
		change_gravity(-1)
	
#changes gravity variables by taking in the direction the variable needs to change
func change_gravity(dir : int):
#increase gravity
	if dir == 1:
		if gravity_level < 10:
			gravity_level += 1
		if gravity_level == 0:
			gravity_level += 1
	else:
#decrease gravity
		if gravity_level > -10:
			gravity_level += -1
		if gravity_level == 0:
			gravity_level -= 1

	
func _process(_delta: float) -> void:
	#changing the direction of gravity
	if gravity_level < 0:
		gravity.gravitydir = -1
		sprite.flip_v = true
	else:
		gravity.gravitydir = 1
		sprite.flip_v = false
		
	if playerglobs.hurt:
		playerglobs.hurt = false
		set_physics_process(false)
		$CanvasLayer/death.show()
		await get_tree().create_timer(0.5).timeout
		$CanvasLayer/death.hide()
		await get_tree().create_timer(1.5).timeout
		set_physics_process(true)
		position = playerglobs.spawnpoint
		
		
	
	
