extends Node2D


func _on_pickup_range_body_entered(body: Node2D) -> void:
	if "Player" in body.name:
		playerglobs.has_key = true
