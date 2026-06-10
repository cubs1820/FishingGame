extends Node2D

var map_array : Array = []
#var pixel_color : Array = []
#@export var noise_map : Image
var noise_map : Image
var sorted_array : Array = []

#@export var map_layer : TileMapLayer
@onready var map_layer: TileMapLayer = $TileMapLayer


var land : Array[Vector2i] = []
var water : Array[Vector2i] = []
var water_depth : Array = []
var sand : Array[Vector2i] = []
var possible_spawns : Array[Vector2i] = []
var water_spawns : Array[Vector2i] = []

var map_w : int
var map_h : int

var median1 : float
var median2 : float
var median : float

var water_median : float
var water_median1 : float
var water_median2 : float
var inshore : float
var nearshore : float
var offshore : float

var player_spawn : Vector2i
var search : Vector2i
var tilesize : int = 16

func _ready():
	if map_layer == null:
		push_error("MapLayer reference failed")
		return
	# Image
	#noise_map = Image.load_from_file("res://Assets/Sprites/Environment/Noise Maps/Noise_map1152x648num2.png")
	#map_w = noise_map.get_width()
	#map_h = noise_map.get_height()
	
	#grab_pixel_color()

	sorted_array.sort()
	
	var array_size : int = sorted_array.size()
	var mid_index : float = array_size / 2
	var mid_index2 : float = mid_index - 1
	
	if array_size % 2 == 1: #Odd number of indexes
		median = sorted_array[mid_index]
	else:
		median1 = sorted_array[mid_index2]
		median2 = sorted_array[mid_index]
		median = (median1 + median2) / 2.0
	

	
	place_land()
	#water_depth.sort()
	
	calc_depth_median()
	
	place_water()
	coord_search()
	get_spawn()
	
	print("water depth: ", water_depth[0])
	#print(water_spawns)
	

# Previous implementation
#func grab_pixel_color() -> void:
	#for y in range(map_h):
		#for x in range(map_w):
			#var color = noise_map.get_pixel(x, y)
			#var color_value : float = color.b #taking the blue color value, RGB values are all the same for the noise map pixels
			#
			#pixel_color.append(snappedf(color_value, 0.01))
			#
			#if pixel_color.size() == map_w:
				#map_array.append(pixel_color.duplicate())
				#sorted_array.append_array(pixel_color)
				#pixel_color.clear()


func place_land() -> void:
	for x in range(map_array.size()):
		for y in range(map_array[x].size()):
			if map_array[x][y] < median:
				#Water Tile
				#map_layer.set_cell(Vector2i(x,y), 4, Vector2i(0,0), 0)
				water.append(Vector2i(x, y))
				water_depth.append(map_array[x][y])
			elif map_array[x][y] > median:
				#Land Tile
				map_layer.set_cell(Vector2i(x,y), 3, Vector2i(0,1), 0)
				land.append(Vector2i(x, y))
			elif map_array[x][y] == median:
				#Sand Tile
				map_layer.set_cell(Vector2i(x, y), 1, Vector2i(0,0), 0)
				sand.append(Vector2i(x, y))

func place_water() -> void:
	print("water depth", water_depth.back())
	print("median", median)
	for x in range(map_array.size()):
		for y in range(map_array[x].size()): # Will says to add new values to an intermediate array and bulk write at the end 
			if map_array[x][y] < median: # median = 0.49
				# Water_depth ranges from 0.1-0.48
				if water_depth[y] < water_median: # water_median = 0.48
					map_layer.set_cell(Vector2i(x,y), 4, Vector2i(0,0), 0)
				if water_depth[y] > water_median:
					map_layer.set_cell(Vector2i(x,y), 4, Vector2i(0,2), 0)
				elif water_depth[y] == water_median:
					map_layer.set_cell(Vector2i(x,y), 4, Vector2i(0,1), 0)
				


func get_spawn() -> void:
	#print(possible_spawns)
	if possible_spawns.size() == 0:
		coord_search()
	else:
		for x in range(possible_spawns.size()):
			#print(possible_spawns[x])
			if possible_spawns[x] not in land && possible_spawns[x] not in sand:  #water.has(possible_spawns[x]):
				water_spawns.append(possible_spawns[x])
	if water_spawns.pick_random() == null:
		print("water_spawns is null")
	else:
		player_spawn = water_spawns.pick_random()
		player_spawn.x *= tilesize
		player_spawn.y *= tilesize
	

func coord_search() -> void:
	var random_sand : Vector2i = sand.pick_random()
	for y in range(-4, 4):
		for x in range(-4, 4):
			var plusx = random_sand.x + x
			var plusy = random_sand.y + y
			#print(plusx, plusy)
			search = Vector2i(plusx, plusy)
			possible_spawns.append(search)
			#print(possible_spawns)

func calc_depth_median() -> void:
	var w_size : int = water.size()
	#print(w_size)
	var w_mid_index : float = w_size / 2.0
	var w_mid_index2 : float = w_mid_index - 1
	if w_size % 2 == 1: #Odd number of indexes
		water_median = water_depth[w_mid_index]
		print(water_median)
	else:
		water_median1 = water_depth[w_mid_index2]
		water_median2 = water_depth[w_mid_index]
		water_median = (water_median1 + water_median2) / 2.0	
