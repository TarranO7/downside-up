extends EnemyState
class_name EnemyAttack

func Enter() -> void:
	"""When attacking the animation will play, the player will be hurt and the enemy will default back to idle"""
	print("entered attack")

	


func _on_attack_area_body_exited() -> void:
	Transitioned.emit(self, "EnemyChase") #back to chase


func _on_attack_area_body_entered(body: Node2D) -> void:
	if "Player" in body.name: #checks if the object that has entered is the player
		player = body #set the player
		sprite.play("attack") #play attack animation
		playerglobs.hurt = true
		get_tree().create_timer(1.5).timeout
		playerglobs.has_key = false
		_on_attack_area_body_exited()
		print("reset player")
