extends Node2D

var isInRange = false

func _on_body_entered(body: Node2D) -> void:
	isInRange = true
	
#Pick up item logic. Currently no logic for adding to inventory
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and isInRange:
		queue_free()
