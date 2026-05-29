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
	pole_node = character.get_child(2)
	fishline_node = main.get_child(3)
	rod_tip = pole_node.get_child(1)
	bobber = fishline_node.get_child(1)
	bobber_pos = bobber.global_position
	character.velocity = character.velocity * Global.GRAVITY
	#print("Reeling in")
	

func _physics_update(_delta: float) -> void:
	if Input.is_action_pressed("Reel"):
		print("Reeling in")
		# maybe change to be an area 2d that the bobber enters to reset pole
		if bobber.global_position.distance_to(character.global_position) > 50:
			on_reel_pressed()
		else:
			#character.queue_free()
			fishline_node.queue_free()
			#pole_node.reset()
			pole_node.queue_free()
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
	tween.tween_property(bobber, "global_position", rod_tip.global_position, 3).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)
