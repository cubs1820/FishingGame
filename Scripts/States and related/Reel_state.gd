extends State

class_name ReelState



func enter() -> void:
	var character = state_machine.get_parent()
	character.velocity = character.velocity * Global.GRAVITY
	print("Reeling in")
	



func handle_input(_event : InputEvent):
	if Input.is_action_pressed("Reel"): # Temporary fix to leave reel state
		state_machine.change_state("idlestate")
