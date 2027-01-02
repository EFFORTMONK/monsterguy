extends State

@export var walk_duration: float = 3.0
var walk_time_remaining: float = walk_duration


func enter() -> void:
	walk_time_remaining = walk_duration


func physics_update(delta: float) -> void:
	if character.is_on_floor():
		character.velocity.x = character.speed * character.direction
		walk_time_remaining -= delta
		
		if walk_time_remaining <= 0:
			finished.emit("Idle")
		
		if character.position.x < character.half_size:
			character.direction = 1
		if character.position.x > character.get_viewport_rect().size.x - character.half_size:
			character.direction = -1
