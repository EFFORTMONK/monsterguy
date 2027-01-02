extends State

@export var idle_duration_min: float = 1.0
@export var idle_duration_max: float = 2.0

var idle_time_remaining: float = 0.0


func enter() -> void:
	var idle_duration: float = randf_range(idle_duration_min, idle_duration_max)
	idle_time_remaining = idle_duration


func physics_update(delta: float) -> void:
	character.velocity.x = 0
	
	if character.is_on_floor():
		idle_time_remaining -= delta
	
	if idle_time_remaining <= 0:
		finished.emit("Walk")
