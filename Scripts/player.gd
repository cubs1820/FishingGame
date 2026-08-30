extends CharacterBody2D


@onready var player : CharacterBody2D = $"."
@onready var main: Node2D = $".."
@onready var sprite_2d: Sprite2D = $Sprite2D

var pole #: CharacterBody2D = $Pole
var rod_tip #: Marker2D = $"Pole/Rod Tip"
var polesprite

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

var caught_fish : Array = []
var num_fish_caught : int = 0

var mouse_pos : Vector2 = DisplayServer.mouse_get_position()

var pole_loc : Vector2
var end_loc : Vector2
var cast_power : float
var cast_direction : int

func _ready() -> void:
	SignalBus.main_ready.connect(set_player_position)
	FishSignals.fish_caught.connect(num_of_fish_caught)


func _process(_delta: float) -> void:
	# Finding pole node
	if player.find_child("Pole", false, false) == null:
		pole = Global.pole3.instantiate()
		player.add_child(pole)
	else:
		pole = get_node("Pole")
	
	

func _physics_process(_delta: float) -> void:
	move_and_slide()


func set_player_position(spawn_loc):
	player.position = spawn_loc

func num_of_fish_caught(caught):
	if caught == true:
		num_fish_caught += 1
		
