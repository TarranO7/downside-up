extends EnemyState
class_name EnemyAttack

func Enter() -> void:
	"""When attacking the animation will play, the player will be hurt and the enemy will default back to idle"""
	print("entered attack")
	sprite.play("attack") #play attack animation
	Transitioned.emit(self, "EnemyChase") #back to chase
	playerglobs.hurt = true
