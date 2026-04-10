extends Node2D
class_name Main

@onready var player: CharacterBody2D = $Player
@onready var tile_map: TileMapLayer = $TileMapLayer
@onready var pole: AnimatedSprite2D = $Player/Pole

@onready var cast_bar: TextureProgressBar = $Camera2D/CastBar

@export var mapw : int = 640
@export var maph : int = 360


var noise_map
var altitude_noise_layer = {}

@export var freq : float = 0.004 # Good gen: (0.004, 1345), (.009, 1000000000000000)
@export var seedd : int  # 1345
@export var octave : int = 0
@export var lacunarity : int = 0
#@export var gain : float = 0
#@export var amplitude : float = 1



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



@onready var bobber: RigidBody2D = $Player/Bobber
@onready var rod_tip: Marker2D = $"Player/Rod Tip"
var mouse_pos : Vector2 = DisplayServer.mouse_get_position()
var cast_state : bool


func _ready() -> void:
	altitude_noise_layer = generate_noisemap(seedd, freq, octave, lacunarity)
	generate_biomes(mapw, maph)
	coord_search()
	get_spawn()
	SignalBus.main_ready.emit(player_spawn)
	SignalBus.casting.connect(casting)

func _process(_delta):
	pass


func casting(check_casting : bool):
	cast_state = check_casting
	if cast_state == true:
		cast_bar.show()
		cast_bar.value += cast_bar.step
	else:
		cast_bar.hide()
		cast_bar.value = 0
	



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
	var map_size = tile_map.get_used_rect()
	#print(map_size)

func get_spawn() -> void:
	if all_water.size() == 0:
		coord_search()
	else:
		for x in range(near_sand.size()):
			if near_sand[x] not in land && near_sand[x] not in sand:  #water.has(possible_spawns[x]):
				water_spawns.append(near_sand[x])
	if water_spawns.pick_random() == null:
		print("water_spawns is null, trying again")
		coord_search()
		get_spawn()
	else:
		player_spawn = water_spawns.pick_random()
		player_spawn.x *= tilesize
		player_spawn.y *= tilesize
		print(player_spawn)
	

func coord_search() -> void:
	var random_sand : Vector2i = sand.pick_random()
	var search : Vector2i
	for y in range(-4, 4):
		for x in range(-4, 4):
			var plusx = random_sand.x + x
			var plusy = random_sand.y + y
			#print(plusx, plusy)
			search = Vector2i(plusx, plusy)
			near_sand.append(search)
