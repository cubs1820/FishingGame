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
var reel_complete : bool = false


func enter() -> void:
	Global.bobber_followable = true
	reel_complete = false
	character = state_machine.get_parent()
	main = character.get_parent()
	pole_node = get_tree().get_first_node_in_group("Pole")
	fishline_node = main.find_child("FishLine", true, false)
	if character.find_child("Rod Tip", true, false) != null:
		rod_tip = character.find_child("Rod Tip", true, false) # = pole_node.get_child(1)
	
	bobber = main.find_child("Bobber", true, false)
	bobber_pos = bobber.global_position
	character.velocity = character.velocity * Global.GRAVITY


#func _physics_update(_delta: float) -> void:
	#if Input.is_action_pressed("Reel"):
		##print("Reeling in")
		## maybe change to be an area 2d that the bobber enters to reset pole
		#if bobber.global_position.distance_to(character.global_position) > 50:
			#on_reel_pressed()
		#elif reel_complete == true:
			#pole_node.queue_free()
			#fishline_node.queue_free()
			#Global.bobber_followable = false
			#state_machine.change_state("idlestate")

func update(_delta: float):
	if Input.is_action_pressed("Reel") && bobber.global_position.distance_to(character.global_position) > 50:
		on_reel_pressed()
	elif reel_complete == true:
		reinstantiate_pole()
		#if bobber.global_position.distance_to(character.global_position) > 50:
			#on_reel_pressed()
		#else:
			#pole_node.queue_free()
			#fishline_node.queue_free()
			#Global.bobber_followable = false
			#state_machine.change_state("idlestate")

func handle_input(_event : InputEvent):
	pass

func on_reel_pressed() -> void:
	var tween = create_tween()
	tween.tween_property(bobber, "global_position", rod_tip.global_position, 1).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)


func _on_stop_reel_zone_body_entered(body: Node2D) -> void:
	reel_complete = true

func reinstantiate_pole() -> void:
	pole_node.queue_free()
	fishline_node.queue_free()
	Global.bobber_followable = false
	state_machine.change_state("idlestate")
