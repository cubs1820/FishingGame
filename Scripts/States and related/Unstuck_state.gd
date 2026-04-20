extends State

class_name UnstuckState

var character


func enter() -> void:
	character = state_machine.get_parent()

	print("Unstuck State")

func handle_input(_event : InputEvent):
	#var unstuck := Input.is_action_pressed("Unstuck")
	#if unstuck == true:
		#character.set_collision_mask_value(1, false)
	#else:
		#character.set_collision_mask_value(1, true)
		#
	if Input.is_action_just_released("Unstuck"):
		state_machine.change_state("idlestate")
