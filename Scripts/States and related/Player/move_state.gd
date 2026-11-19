extends State

class_name MoveState
@onready var animation_player: AnimatedSprite2D = $"../../AnimationPlayer"

@export var max_speed : float = 500
var current_speed : float = 0
var accel : float = 50
var decel : float = 5
var cast_boat_speed : float = 50
var cast_boat_decel : float = 5

var rot_speed : float = 15
var target_angle : float

var character
var pole

func enter() -> void:
	Global.moving = true
	Global.bobber_followable = false
	#print("Move State")
	character = state_machine.get_parent()
	pole = get_tree().get_first_node_in_group("Pole")
	var main = get_node("/root/main")
	if main.find_child("FishLine", false, false) == null && character.find_child("FishLine", true, false) == null:
		if main.find_child("Pole", true, false) != null:
			pole.queue_free()


func _physics_update(delta: float) -> void:
	character = state_machine.get_parent()
	var input : Vector2 = Vector2(Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"), 
	Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")).normalized()
	
	
	if input == Vector2.ZERO:
		state_machine.change_state("idlestate")
		return
	
	var velocity_weight_x : float = 1.0 - exp( -(accel if input.x else decel) * delta)
	character.velocity.x = lerp(character.velocity.x, input.x * max_speed, velocity_weight_x)
	
	var velocity_weight_y : float = 1.0 - exp( -(accel if input.y else decel) * delta)
	character.velocity.y = lerp(character.velocity.y, input.y * max_speed, velocity_weight_y)
	
	target_angle = Vector2.UP.angle_to(character.velocity)
	if character.velocity.length() > 0:
		character.rotation = lerp_angle(character.rotation, target_angle, delta * rot_speed)
	
	var unstuck := Input.is_action_pressed("Unstuck")
	if unstuck == true:
		character.set_collision_mask_value(2, false)
		if !animation_player.is_playing():
			animation_player.show()
			animation_player.play("Start Running")
		
		#character.velocity *= .3 #REMEMBER TO UNCOMMENT LATER
	else:
		character.set_collision_mask_value(2, true)
		animation_player.stop()
		animation_player.hide()
	
	if Input.is_action_just_released("Unstuck"):
		animation_player.stop()
		animation_player.hide()
	
	character.move_and_slide()

func handle_input(_event : InputEvent):
	if Input.is_action_pressed("Cast"):
		state_machine.change_state("caststate")
	

func exit():
	Global.moving = false


func _on_animation_player_animation_finished() -> void:
	animation_player.play("Keep Running")
