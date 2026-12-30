extends Node2D
func _ready() -> void:
	$key.hide()
	
func _process(delta: float) -> void:
	if playerglobs.has_key:
		$key.show()
	else:
		$key.hide()
