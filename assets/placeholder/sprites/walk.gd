extends State


func physics_update(_delta: float) -> void:
	if character.is_on_floor():
		character.velocity.x = character.speed * character.direction
		
		if character.position.x < character.half_size:
			character.direction = 1
		if character.position.x > character.get_viewport_rect().size.x - character.half_size:
			character.direction = -1
