extends Node

class_name FishState


# Reference to state machine
var fish_state_machine : FishStateMachine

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
