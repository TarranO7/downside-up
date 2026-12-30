extends CharacterBody2D
@onready var spawnpoint: Vector2 = global_position
#apply physics updates
func _physics_process(_delta: float) -> void:
	if not is_on_floor():
		velocity.y += 100 #gravity
	move_and_slide()
	$test.text = "Enemy velocity: " + str(velocity) #testing purposes

	if playerglobs.hurt:
		$Sprite2D.play("attack")
		await get_tree().create_timer(2.5).timeout
		position = spawnpoint
