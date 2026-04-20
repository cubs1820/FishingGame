extends State

class_name IdleState



func enter() -> void:
	print("Idle State")

func _physics_update(_delta: float) -> void:
	var character = state_machine.get_parent()
	character.velocity = character.velocity * Global.GRAVITY

func handle_input(_event : InputEvent):
	if Input.is_action_pressed("ui_left") or Input.is_action_pressed("ui_right") or Input.is_action_pressed("ui_up") or Input.is_action_pressed("ui_down"):
		state_machine.change_state("movestate")
	elif Input.is_action_pressed("Cast"):
		state_machine.change_state("caststate")
	#elif Input.is_action_pressed("Unstuck"):
		#state_machine.change_state("unstuckstate")
	pass
	
