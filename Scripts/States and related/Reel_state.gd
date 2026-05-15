extends State

class_name ReelState

var main
var character
var bobber
var bobber_pos : Vector2
var fishline_node
var pole_node
var rod_tip
var reel_speed : float = 10


func enter() -> void:
	character = state_machine.get_parent()
	main = character.get_parent()
	fishline_node = main.get_child(3)
	pole_node = main.get_child(2)
	rod_tip = main.get_child(1)
	bobber = fishline_node.get_child(1)
	bobber_pos = bobber.global_position
	character.velocity = character.velocity * Global.GRAVITY
	#print("Reeling in")
	

func _physics_update(_delta: float) -> void:
	if Input.is_action_pressed("Reel"):
		print("Reeling in")
		if bobber.global_position.distance_to(character.global_position) > 50:
			on_reel_pressed()
		# add if statement to break while loop when bobber enters area2d around player model
		else:
			fishline_node.queue_free()
			state_machine.change_state("idlestate")

func handle_input(_event : InputEvent):
	#if Input.is_action_pressed("Reel"): # Temporary fix to leave reel state
		#print("Reeling in")
		##
		#if bobber != null:
			#bobber.global_position = bobber_pos.move_toward(character.global_position, 2)
			pass

func on_reel_pressed() -> void:
	var tween = create_tween()
	tween.tween_property(bobber, "global_position", rod_tip.position, 3).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)
