extends State

class_name IdleState


var character
var pole
var fishline
var pinj
var rod_tip_node
var pole_tip : Vector2

func enter() -> void:
	#print("Idle State")
	#Global.bobber_followable = false
	#var bobber_followable : bool = false
	#SignalBus.can_follow_bobber.emit(bobber_followable)
	
	character = state_machine.get_parent()
	pole = character.get_node("Pole")
	var main = get_node("/root/main")
	if main.find_child("FishLine", false, false) == null && character.find_child("FishLine", true, false) == null:
		if main.find_child("Pole", true, false) != null:
			pole.queue_free()


func _physics_update(_delta: float) -> void:
	#var character = state_machine.get_parent()
	character.velocity = character.velocity * Global.GRAVITY

func handle_input(_event : InputEvent):
	if Input.is_action_pressed("ui_left") or Input.is_action_pressed("ui_right") or Input.is_action_pressed("ui_up") or Input.is_action_pressed("ui_down"):
		state_machine.change_state("movestate")
	elif Input.is_action_pressed("Cast"):
		state_machine.change_state("caststate")

func rod_tip_update(pos):
	pole_tip = pos
