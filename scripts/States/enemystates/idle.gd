extends EnemyState
class_name EnemyIdle

func Enter():
	print("entered idle")
	sprite.play("idle")
	
func _on_detection_area_body_entered(body: Node2D) -> void:
	"""Player has entered the detection area of the enemy"""
	print("detected in idle") #testing
	if "Player" in body.name: #checks if the object that has entered is the player
		Transitioned.emit(self, "EnemyChase")
