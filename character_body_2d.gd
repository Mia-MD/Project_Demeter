extends CharacterBody2D

@export var speed = 100

func get_input():
	var input_direction = Input.get_vector("left","right","up", "down");
	velocity = input_direction * speed
	
# Idk why it seems like the character becomes blurry when it moves...
func _physics_process(delta: float) -> void:
	get_input()
	move_and_slide() 
