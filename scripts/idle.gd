extends State

@export var idle_duration_min: float = 2.0
@export var idle_duration_max: float = 10.0

var idle_time_remaining: float = 0.0


func enter() -> void:
	var roll: float = randf()
	var squashed_roll: float = roll * roll
	var idle_duration: float = lerpf(idle_duration_min, idle_duration_max, squashed_roll)
	idle_time_remaining = idle_duration
	#print("Idle duration: ", idle_duration)
	


func physics_update(delta: float) -> void:
	character.velocity.x = 0
	
	if character.is_on_floor():
		idle_time_remaining -= delta
		#print(idle_time_remaining)
	
	if idle_time_remaining <= 0:
		finished.emit("Walk")
