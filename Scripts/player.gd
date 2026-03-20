extends CharacterBody2D

@onready var player : CharacterBody2D = $"."
#@onready var terrain = $"../TerrainGeneration"
@onready var main: Node2D = $".."
@onready var sprite_2d: Sprite2D = $Sprite2D

@export var max_speed : float = 5000
var current_speed : float = 0
var accel : float = 50
var decel : float = 5

var rot_speed : float = 10
var target_angle : float


var accept_input : bool = true

func _ready() -> void:
	SignalBus.main_ready.connect(set_player_position)
	#print(player_spawn)
	


func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var input : Vector2 = Vector2(Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"), 
	Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")).normalized()
	
	var velocity_weight_x : float = 1.0 - exp( -(accel if input.x else decel) * delta)
	velocity.x = lerp(velocity.x, input.x * max_speed, velocity_weight_x)
	
	var velocity_weight_y : float = 1.0 - exp( -(accel if input.y else decel) * delta)
	velocity.y = lerp(velocity.y, input.y * max_speed, velocity_weight_y)
	
	
	
	target_angle = Vector2.UP.angle_to(velocity)
	if velocity.length() > 0:
		rotation = lerp(rotation, target_angle, delta * rot_speed)
	if target_angle < 0:
		sprite_2d.flip_h
	
	var unstuck := Input.is_action_pressed("Unstuck")
	if unstuck == true:
		player.set_collision_mask_value(1, false)
	else:
		player.set_collision_mask_value(1, true)
	
	move_and_slide()



#func process_movement() -> void:
	## Get the input direction and handle the movement/deceleration.
	## As good practice, you should replace UI actions with custom gameplay actions.
	##var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	#
	#if direction != Vector2.ZERO:
		#velocity = direction * speed
		#
	#else:
		#velocity = Vector2.ZERO

func set_player_position(spawn_loc):
	player.position = spawn_loc

	return player.position
