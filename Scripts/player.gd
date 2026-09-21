extends CharacterBody2D

@onready var player : CharacterBody2D = $"."
@onready var main: Node2D = $".."
@onready var sprite_2d: Sprite2D = $Sprite2D

var pole #: CharacterBody2D = $Pole
var rod_tip #: Marker2D = $"Pole/Rod Tip"
var polesprite

@export var stat_sheet : Resource

#@export var max_speed : float = 5000
var current_speed : float = 0
var accel : float = 50
var decel : float = 5
var cast_boat_speed : float = 50
var cast_boat_decel : float = 5

var rot_speed : float = 30
var target_angle : float

var num_fish_caught : int = 0

var mouse_pos : Vector2 = DisplayServer.mouse_get_position()

var pole_loc : Vector2
var end_loc : Vector2
var cast_power : float
var cast_direction : int
var fish_data_array : Array[Array] = []
var fish_weight : float
var fish_length : float
#var num_fish_added : int = 0


func _ready() -> void:
	SignalBus.main_ready.connect(set_player_position)
	FishSignals.fish_info.connect(fish_data_collector)
	var _process_mode = player.PROCESS_MODE_PAUSABLE


func _process(_delta: float) -> void:
	if FishSignals.fish_info.is_connected(fish_data_collector):
		pass
	else:
		FishSignals.fish_info.connect(fish_data_collector)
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

func fish_data_collector(fish_data):
	fish_weight = fish_data[0]
	fish_length = fish_data[1]
	fish_data_array.append(fish_data)
	print(fish_data_array)
	num_fish_caught = fish_data_array.size()

func check_fish_size(fish_data) -> void:
	if fish_data_array.size() == 0:
		stat_sheet.largest_fish = fish_data_array[0][0] # Fish array stores weight in [i][0] and length in [i][1]
	for i in fish_data_array.size():
		if fish_weight > fish_data_array[i][0]:
			stat_sheet.largest_fish = fish_weight
