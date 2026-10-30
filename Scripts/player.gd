extends CharacterBody2D

@onready var player : CharacterBody2D = $"."
@onready var main: Node2D = $".."
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var bobber: RigidBody2D = $Pole/FishLine/Bobber
@onready var tile_map_layer: TileMapLayer = $"../TileMapLayer"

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

var used_rect

func _ready() -> void:
	SignalBus.main_ready.connect(set_player_position)
	#var _process_mode = player.PROCESS_MODE_ALWAYS
	#bobber.process_mode = Node.PROCESS_MODE_DISABLED
	used_rect = tile_map_layer.get_used_rect()

func _process(_delta: float) -> void:
	var player_tile_pos = tile_map_layer.local_to_map(player.position)
	var tile_pos_normalized = Vector2(player_tile_pos - used_rect.position) / Vector2(Global.mapw, Global.maph)
	SignalBus.send_player_pos.emit(tile_pos_normalized)
	TestSaveload.map.last_position = player.position
	# Finding pole node
	if player.find_child("Pole", false, false) == null:
		resinstantiate_pole()
	else:
		pole = get_node("Pole")

func _physics_process(_delta: float) -> void:
	move_and_slide()

func set_player_position(spawn_loc):
	if TestSaveload.map.new_game == true:
		player.position = spawn_loc
		remove_pole_node()
	else:
		player.position = TestSaveload.map.last_position
		remove_pole_node()

func resinstantiate_pole() -> void:
	pole = Global.pole3.instantiate()
	player.add_child(pole)

func remove_pole_node() -> void:
	var pole1 = player.find_child("Pole", false, false)
	var fline = player.find_child("FishLine", true, false)
	fline.queue_free()
	pole1.queue_free()

func check_fish_size(_fish_data) -> void:
	if fish_data_array.size() == 0:
		stat_sheet.largest_fish = fish_data_array[0][0] # Fish array stores weight in [i][0] and length in [i][1]
	for i in fish_data_array.size():
		if fish_weight > fish_data_array[i][0]:
			stat_sheet.largest_fish = fish_weight
