extends State

@export var idle_duration: float = 2.0
var idle_time_remaining: float = idle_duration


func enter() -> void:
	idle_time_remaining = 2.0


func physics_update(delta: float) -> void:
	character.velocity.x = 0
	idle_time_remaining -= delta
	
	if idle_time_remaining <= 0:
		finished.emit("Walk")
