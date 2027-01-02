extends State

var idle_time_remaining: float = 2.0

func physics_update(delta: float) -> void:
	character.velocity.x = 0
	idle_time_remaining -= delta
