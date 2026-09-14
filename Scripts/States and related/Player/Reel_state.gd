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
var reel_to_mouse : Vector2
var min_reel_range : int = 50
var first_reel : bool = true
var fish_caught_in_other_state : bool = false

func _ready() -> void:
	SignalBus.to_mouse_to_reelstate.connect(get_to_mouse)
	FishSignals.fish_caught.connect(on_fish_caught)

func enter() -> void:
	Global.bobber_followable = true
	reel_complete = false
	first_reel = true
	character = state_machine.get_parent()
	main = character.get_parent()
	pole_node = get_tree().get_first_node_in_group("Pole")
	fishline_node = main.find_child("FishLine", true, false)
	if character.find_child("Rod Tip", true, false) != null:
		rod_tip = character.find_child("Rod Tip", true, false) # = pole_node.get_child(1)
	
	bobber = get_tree().get_first_node_in_group("Bobber") #main.find_child("Bobber", true, false) #
	bobber_pos = bobber.global_position
	character.velocity = character.velocity * Global.GRAVITY


func get_to_mouse(to_mouse : Vector2) -> void:
	reel_to_mouse = to_mouse

func update(_delta: float):
	if Input.is_action_pressed("Reel") || fish_caught_in_other_state == true:
		on_reel_pressed()
	if reel_complete == true:
		reinstantiate_pole()

func handle_input(_event : InputEvent):
	pass

func on_reel_pressed() -> void:
	if first_reel == true:
		var tween = create_tween()
		tween.tween_property(bobber, "global_position", rod_tip.global_position, 1).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)
		first_reel = false
		fish_caught_in_other_state = false
	else:
		pass

func _on_stop_reel_zone_body_entered(_body: Node2D) -> void:
	reel_complete = true
	SignalBus.reel_complete.emit(reel_complete)

func reinstantiate_pole() -> void:
	pole_node.queue_free()
	fishline_node.queue_free()
	Global.bobber_followable = false
	state_machine.change_state("idlestate")

func on_fish_caught(value) -> void:
	fish_caught_in_other_state = value
