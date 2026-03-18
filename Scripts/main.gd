extends Node2D

#@onready var player: CharacterBody2D = $Player
@onready var tile_map: TileMapLayer = $TileMapLayer

@export var mapw : int = 640
@export var maph : int = 360

var noise_map
var altitude_noise_layer = {}
@export var freq : float = 0.004 # Good gen: (0.004, 1345), (.009, 1000000000000000)
@export var seedd : int  # 1345
#@export var octave : int = 0
#@export var lacunarity : int = 0
#@export var gain : float = 0
#@export var amplitude : float = 1



func _ready() -> void:
	altitude_noise_layer = generate_noisemap(seedd, freq)
	generate_biomes(mapw, maph)




func generate_noisemap(noise_seed, frequency):
	noise_map = FastNoiseLite.new()
	noise_map.noise_type = FastNoiseLite.TYPE_PERLIN
	noise_map.seed = noise_seed
	noise_map.frequency = frequency
	#noise_map.fractal_octaves = oct
	#noise_map.fractal_lacunarity = lac
	#noise_map.fractal_gain = g
	
	var grid = {}
	var g_val : Array = []
	for x in mapw:
		for y in maph:
			var val = abs(noise_map.get_noise_2d(x, y) * 2 - 1)
			var trunc_val = snappedf(val, 0.01)
			grid[Vector2i(x, y)] = trunc_val
			#print(grid[Vector2i(x, y)])
			#g_val.append(grid[Vector2i(x, y)])
	#print("grid length: ", grid.size())
	
	#g_val.sort()
	#var g_size : int = g_val.size()
	#var mid_index : float = g_size / 2.0
	#var mid_index2 : float = mid_index - 1
	#var median : int
	#var gmed1 : int
	#var gmed2 : int
	#if g_size % 2 == 1: #Odd number of indexes
		#median = grid[mid_index]
		#print("Median: ", median)
	#else:
		#gmed1 = g_val[mid_index]
		#gmed2 = g_val[mid_index2]
		#median = (gmed1 + gmed2) / 2.0
		#print("Median: ", median)
	
	return grid

func generate_biomes(width, height):
	for x in width:
		for y in height:
			var pos = Vector2i(x, y)
			var alt = altitude_noise_layer[pos]
			
			if alt < 0.9: # Deep 
				tile_map.set_cell(pos, 4, Vector2i(0, 0), 0)
			elif alt >= 0.9 && alt < 1.1: # Medium Depth
				tile_map.set_cell(pos, 4, Vector2i(0, 1), 0)
			elif alt >= 1.1 && alt < 1.22: # Shallow 
				tile_map.set_cell(pos, 4, Vector2i(0, 2), 0)
			elif alt >= 1.22 && alt < 1.25: # Sand
				tile_map.set_cell(pos, 1, Vector2i(0, 0), 0)
			else: # Land
				tile_map.set_cell(pos, 3, Vector2i(0,0), 0)
	
