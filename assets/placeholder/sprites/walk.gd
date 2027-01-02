extends State

@export var walk_duration_min: float = 3.0
@export var walk_duration_max: float = 5.0

var walk_time_remaining: float = 0.0


func enter() -> void:
	character.direction = [1, -1].pick_random()
	
	var walk_duration: float = randf_range(walk_duration_min, walk_duration_max)
	walk_time_remaining = walk_duration


func physics_update(delta: float) -> void:
	if character.is_on_floor():
		if character.position.x < character.half_size:
			character.direction = 1
		if character.position.x > character.get_viewport_rect().size.x - character.half_size:
			character.direction = -1
		
		character.velocity.x = character.speed * character.direction
		walk_time_remaining -= delta
		
		if walk_time_remaining <= 0:
			finished.emit("Idle")
