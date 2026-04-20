extends CharacterBody2D


@onready var player : CharacterBody2D = $"."
@onready var main: Node2D = $".."
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var pole: AnimatedSprite2D = $Pole
#@onready var rod_tip: Marker2D = $"Pole/Rod Tip"
@onready var rod_tip: Marker2D = $"Pole/Rod Tip"

# Casting progress bar animation arrays
@export var progress_animation : Array[CompressedTexture2D]

#@export var max_speed : float = 5000
var current_speed : float = 0
var accel : float = 50
var decel : float = 5
var cast_boat_speed : float = 50
var cast_boat_decel : float = 5

var rot_speed : float = 30
var target_angle : float
var is_casting : bool = false
var isReeling : bool = false
var isReelingFish : bool = false

var mouse_pos : Vector2 = DisplayServer.mouse_get_position()
#var local_mouse_pos = get_local_mouse_position()
var pole_loc : Vector2
var end_loc : Vector2
var cast_power : float
var cast_direction : int

func _ready() -> void:
	SignalBus.main_ready.connect(set_player_position)
	

func _process(_delta: float) -> void:
	pole_loc = rod_tip.global_position
	#cast_state()


func _physics_process(_delta: float) -> void:
	#var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	#var input : Vector2 = Vector2(Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"), 
	#Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")).normalized()
	#
	#if is_casting == true:
		#var velocity_weight_x : float = 1.0 - exp( -(decel) * delta)
		#velocity.x = lerp(velocity.x, input.x * cast_boat_speed, velocity_weight_x)
		#
		#var velocity_weight_y : float = 1.0 - exp( -(decel) * delta)
		#velocity.y = lerp(velocity.y, input.y * cast_boat_speed, velocity_weight_y)
		#
	#else:
		#var velocity_weight_x : float = 1.0 - exp( -(accel if input.x else decel) * delta)
		#velocity.x = lerp(velocity.x, input.x * max_speed, velocity_weight_x)
		#
		#var velocity_weight_y : float = 1.0 - exp( -(accel if input.y else decel) * delta)
		#velocity.y = lerp(velocity.y, input.y * max_speed, velocity_weight_y)


	
	move_and_slide()

#func cast_state():
	#if Input.is_action_pressed("Cast"):
		#is_casting = true
	#else:
		#is_casting = false
	#
	#SignalBus.casting.emit(is_casting)




func set_player_position(spawn_loc):
	player.position = spawn_loc
