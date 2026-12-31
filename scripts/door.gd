extends Node2D


func _on_doorentered_body_entered(body: Node2D) -> void:
	if body.name == "Player" and playerglobs.has_key:
		$AnimatedSprite2D.play("open")
		body.set_physics_process(false)
		await get_tree().create_timer(1).timeout
		body.set_physics_process(true)
		playerglobs.level_complete = true
