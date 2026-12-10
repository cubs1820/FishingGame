extends Node

class_name SushiState


# Reference to state machine
var sushi_state_machine : SushiStateMachine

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
