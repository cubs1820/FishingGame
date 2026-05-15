extends State

class_name IdleState


var character
var pole
var fishline
var pinj
var rod_tip_node
var pole_tip : Vector2

func enter() -> void:
	print("Idle State")
	#SignalBus.rod_tip_pos.connect(rod_tip_update)
	character = state_machine.get_parent()
	pole = character.get_child(2)
	if pole.find_child("FishLine", false, false) == null:
		pole.add_child(Global.fishline_pre)
		fishline = pole.get_child(2)
		pinj = fishline.get_child(1)
		rod_tip_node = pole.get_child(1)
		
		
	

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

func rod_tip_update(pos):
	pole_tip = pos
