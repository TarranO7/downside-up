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
		


	


func _on_chasestart_body_entered(body: Node2D) -> void:
	if body.name == "Player" and not activated:
		$runLabel.show()


func _on_chaseend_body_entered(body: Node2D) -> void:
	if body.name == "Player" and not activated:
		$runLabel.hide()
		activated = true
