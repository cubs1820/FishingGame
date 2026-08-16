extends Node2D
class_name Main

@onready var player: CharacterBody2D = $Player
@onready var tile_map: TileMapLayer = $TileMapLayer
@onready var pole: CharacterBody2D = $Player/Pole
@onready var rod_tip: Marker2D = $"Player/Pole/PoleSprite/Rod Tip"

@onready var left_edge: CollisionShape2D = $"Left Edge/CollisionShape2D"
@onready var top_edge: CollisionShape2D = $"Top Edge/CollisionShape2D"
@onready var bot_edge: CollisionShape2D = $"Bot Edge/CollisionShape2D"
@onready var right_edge: CollisionShape2D = $"Right Edge/CollisionShape2D"
#@onready var bobber: RigidBody2D = $Player/Bobber
@onready var player_spawn_area: CollisionShape2D = $"Player Spawn Area/CollisionShape2D"

@onready var cast_bar: TextureProgressBar = $Camera2D/CastBar

@export var mapw : int = 640
@export var maph : int = 360
var _map_size

var noise_map
var altitude_noise_layer = {}

@export var freq : float = 0.004 # Good gen(freq, seed, octave, lac): (.009, 7272727, 10, 2), (.009, 69420, 10, 2)
@export var seedd : int  # 1345
@export var octave : int = 0
@export var lacunarity : int = 0
#@export var gain : float = 0
#@export var amplitude : float = 1

var top_shape
var bot_shape
var left_shape
var right_shape

var player_spawn : Vector2i
var tilesize : int = 16

# Map gen and spawn arrays
var water_spawns : Array = []
var near_sand : Array = []
var all_water : Array = []
var s_water : Array = []
var m_water : Array = []
var d_water : Array = []
var land : Array = []
var sand : Array = []



var mouse_pos : Vector2 = DisplayServer.mouse_get_position()
var cast_state : bool

# Draw Fishing Line vars
var distance_traveled : float
var fish_line : Line2D


func _ready() -> void:
	top_shape = top_edge.shape.extents
	bot_shape = bot_edge.shape.extents
	left_shape = left_edge.shape.extents
	right_shape = right_edge.shape.extents
	
	#var top_shape_extents : Vector2 = Vector2(-top_shape.x, top_shape.y)
	#var bot_shape_extents : Vector2 = Vector2(-bot_shape.x, bot_shape.y)
	#var left_shape_extents : Vector2 = Vector2(-left_shape.x, left_shape.y)
	#var right_shape_extents : Vector2 = Vector2(-right_shape.x, right_shape.y)
	
	altitude_noise_layer = generate_noisemap(seedd, freq, octave, lacunarity)
	generate_biomes(mapw, maph)
	coord_search()
	get_spawn()
	SignalBus.main_ready.emit(player_spawn)


func _process(_delta):
	pass

func generate_noisemap(noise_seed, frequency, oct, lac):
	noise_map = FastNoiseLite.new()
	noise_map.noise_type = FastNoiseLite.TYPE_PERLIN
	noise_map.seed = noise_seed
	noise_map.frequency = frequency
	noise_map.fractal_octaves = oct
	noise_map.fractal_lacunarity = lac
	#noise_map.fractal_gain = g
	
	var grid = {}
	for x in mapw:
		for y in maph:
			var val = abs(noise_map.get_noise_2d(x, y) * 2 - 1)
			var trunc_val = snappedf(val, 0.01)
			grid[Vector2i(x, y)] = trunc_val
	
	
	return grid

func generate_biomes(width, height):
	for x in width:
		for y in height:
			var pos = Vector2i(x, y)
			var alt = altitude_noise_layer[pos]
			
			if alt < 0.9: # Deep 
				tile_map.set_cell(pos, 4, Vector2i(0, 0), 0)
				d_water.append(Vector2i(x, y))
				all_water.append(Vector2i(x, y))
			elif alt >= 0.9 && alt < 1.1: # Medium Depth
				tile_map.set_cell(pos, 4, Vector2i(0, 1), 0)
				m_water.append(Vector2i(x, y))
				all_water.append(Vector2i(x, y))
			elif alt >= 1.1 && alt < 1.22: # Shallow 
				tile_map.set_cell(pos, 4, Vector2i(0, 2), 0)
				s_water.append(Vector2i(x, y))
				all_water.append(Vector2i(x, y))
			elif alt >= 1.22 && alt < 1.25: # Sand
				tile_map.set_cell(pos, 1, Vector2i(0, 0), 0)
				sand.append(Vector2i(x, y))
			else: # Land
				tile_map.set_cell(pos, 3, Vector2i(0,0), 0)
				land.append(Vector2i(x, y))
	_map_size = tile_map.get_used_rect()

func get_spawn() -> void:
	var attempts : int = 0
	if all_water.size() == 0:
		coord_search()
	else:
		for x in range(near_sand.size()):
			if near_sand[x] not in land && near_sand[x] not in sand: 
				water_spawns.append(near_sand[x])
	if water_spawns.pick_random() == null:
		print("water_spawns is null, trying again")
		coord_search()
		get_spawn()
	else:
		var possible_spawn = water_spawns.pick_random()
		#print(water_spawns)
		possible_spawn.x *= tilesize
		possible_spawn.y *= tilesize
		print("Possible :", possible_spawn)
		#if possible_spawn.x < _map_size.size.x && possible_spawn.y < _map_size.size.y:
		if position_in_r(possible_spawn) == true:
			player_spawn = possible_spawn
			#player_spawn.x *= tilesize
			#player_spawn.y *= tilesize
			print("player spawn", player_spawn)
		else:
			#get_spawn()
			print("Spawn point not in spawn box")
			coord_search()
			get_spawn()
	attempts += 1
	if attempts > 5:
		print("Max attempts reached")
		return
	

func position_in_r(position: Vector2) -> bool:
	var rec : RectangleShape2D = player_spawn_area.shape
	var size : Vector2 = rec.size
	
	var t_left : Vector2 = player_spawn_area.global_position - (size / 2)
	var rect : Rect2 = Rect2(t_left, size)
	#print("rect: ", rect.size)
	return rect.has_point(position)


func coord_search() -> void:
	var random_sand : Vector2i = sand.pick_random()
	var search : Vector2i
	for y in range(-4, 4):
		for x in range(-4, 4):
			var plusx = random_sand.x + x
			var plusy = random_sand.y + y
			search = Vector2i(plusx, plusy)
			near_sand.append(search)
