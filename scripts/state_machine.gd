extends Node

var current_state: State


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_state = $Idle


func _physics_process(delta: float) -> void:
	current_state.physics_update(delta)
