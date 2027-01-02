class_name State
extends Node

@warning_ignore("unused_signal")
signal finished(next_state: String)

@onready var character: Char = owner


func enter() -> void:
	pass


func physics_update(_delta: float) -> void:
	pass
