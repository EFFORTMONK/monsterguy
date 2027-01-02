class_name Char
extends CharacterBody2D

var direction: int = -1
var speed: float = 50.0
var half_size: float = 32.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	move_and_slide()
