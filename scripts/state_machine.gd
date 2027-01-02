extends Node

var current_state: State


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_state = $Idle
	
	for child: State in get_children():
		child.finished.connect(change_state)
	
	current_state.enter()


func _physics_process(delta: float) -> void:
	current_state.physics_update(delta)


func change_state(next_state: String) -> void:
	current_state = get_node(next_state)
	current_state.enter()
