extends Node

class_name State


# Reference to state machine
var state_machine : StateMachine

# Virtual methods that children can override
func enter():
	pass

func exit():
	pass

func update(_delta : float):
	pass

func _physics_update(_delta: float) -> void:
	pass

func handle_input(_event : InputEvent):
	pass
