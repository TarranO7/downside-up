extends Node2D
@onready var activated = false

func _ready() -> void:
	playerglobs.spawnpoint = Vector2(0,0)
	playerglobs.has_key = false #ensure key is not picked up on start
	
	
func _process(delta: float) -> void:
	if playerglobs.hurt:
		$runLabel.set_text("BRUTAL")
		await get_tree().create_timer(3).timeout
		$runLabel.hide()
		$runLabel.set_text("DODGE!!!")
		$Key/"PICK UP KEY".set_text("PICK UP KEY\nV")
		activated = false
		playerglobs.has_key = false
	#showing key or not
	if not playerglobs.has_key: #doesnt have key
		$Key/AnimatedSprite2D.show()
		$Key/"PICK UP KEY".show()
		$keybarrier/barrier.disabled = false
	else: #does
		$Key/AnimatedSprite2D.hide()
		$Key/"PICK UP KEY".set_text("NICE")
		$keybarrier/barrier.disabled = true
		await get_tree().create_timer(2).timeout
		$Key/"PICK UP KEY".hide()
		
	if playerglobs.level_complete:
		playerglobs.level_complete = false
		if 2 not in playerglobs.unlocked_levels:
			var main = get_tree().current_scene
			playerglobs.unlocked_levels.append(2)
			var completescreen = preload("res://scenes/level_complete.tscn").instantiate()
			queue_free()
			main.add_child(completescreen)


	


func _on_chasestart_body_entered(body: Node2D) -> void:
	if body.name == "Player" and not activated:
		$runLabel.show()


func _on_chaseend_body_entered(body: Node2D) -> void:
	if body.name == "Player" and not activated:
		$runLabel.hide()
		activated = true
