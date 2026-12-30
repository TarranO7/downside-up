extends EnemyState
class_name EnemyChase

#declaring variables
var dir : int
func Enter():
	print("entered enemychase") #testing
	sprite.play("chase")
	

func _on_detection_area_body_entered(body: Node2D) -> void:
	"""Player has entered the detection area of the enemy"""
	if "Player" in body.name: #checks if the object that has entered is the player
		player = body #set the player
		playerinradius = true

func _on_detection_area_body_exited(body: Node2D) -> void:
	"""Player has exited the detection area of the enemy"""
	print("not detected") #testing
	if "Player" in body.name: #checks if the object that has exited is the player
		enemy.velocity.x = 0
		Transitioned.emit(self, "EnemyIdle")

func Update(_delta) -> void:
	"""update the direction that the enemy should move"""
	if playerinradius:
		if player.position.x < enemy.position.x:
			dir = -1
			sprite.flip_h = true
		elif player.position.x > enemy.position.x:
			dir = 1
			sprite.flip_h = false
		else:
			dir = 0
	if playerglobs.hurt == true:
		enemy.velocity.x = 0
		Transitioned.emit(self, "EnemyIdle")
		
		

func Physics_Update(_delta: float):
	"""apply velocity onto the enemy"""
	enemy.velocity.x = movement_speed * dir


func _on_attack_area_body_entered(_body: Node2D) -> void:
	Transitioned.emit(self,"EnemyAttack") #change to attack state
