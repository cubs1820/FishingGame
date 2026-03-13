extends Node2D

var map_array : Array = []
var pixel_color : Array = []
#@export var noise_map : Image
var noise_map : Image
var sorted_array : Array = []

@export var map_layer : TileMapLayer
#@onready var map_layer: TileMapLayer = $TileMapLayer

var land : Array = []
var water : Array = []
var sand : Array = []
var possible_spawns : Array = []

var map_w : int
var map_h : int

var median1 : float
var median2 : float
var median : float

var player_spawn : Vector2i
var search : Vector2i

func _ready():
	if map_layer == null:
		push_error("MapLayer reference failed")
		return
	
	
	noise_map = Image.load_from_file("res://Assets/Sprites/Environment/Noise Maps/Noise_Map1152x648.png")
	map_w = noise_map.get_width()
	map_h = noise_map.get_height()
	
	grab_pixel_color()
	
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
	
	generate_tilemap()
	#print(pixel_color)
	#print(map_array)
	#print(pixel_color.size())
	#print(map_array[1][1])
	
	#print(sand)
	#print(possible_spawns)

func grab_pixel_color() -> void:
	for y in range(map_h):
		for x in range(map_w):
			var color = noise_map.get_pixel(x, y)
			var color_value : float = color.b #taking the blue color value, RGB values are all the same for the noise map pixels
			
			pixel_color.append(snappedf(color_value, 0.01))
			
			if pixel_color.size() == map_w:
				map_array.append(pixel_color.duplicate())
				sorted_array.append_array(pixel_color)
				pixel_color.clear()
	

func generate_tilemap() -> void:
	for x in range(map_array.size()):
		for y in range(map_array[x].size()):
			if map_array[x][y] > median:
				#Water Tile
				map_layer.set_cell(Vector2i(x,y), 2, Vector2i(0,0), 0)
				water.append(Vector2i(x, y))
			elif map_array[x][y] < median:
				#Land Tile
				map_layer.set_cell(Vector2i(x,y), 0, Vector2i(0,0), 0)
				land.append(Vector2i(x, y))
			elif map_array[x][y] == median:
				#Sand Tile
				map_layer.set_cell(Vector2i(x, y), 1, Vector2i(0,0), 0)
				sand.append(Vector2i(x, y))


func get_spawn() -> void:
	var random_sand : Vector2i = sand.pick_random()
	for x in range(10):
		for y in range(10):
			var plusx = random_sand.x + x # right now only searching 1 direction
			var plusy = random_sand.y + y
			search = Vector2i(plusx, plusy)
			if water.has(search):
				possible_spawns.append(search)
	
	print(search)
	player_spawn = possible_spawns.pick_random()



#func calculate_median(color_array) -> float:
	#var sorted_array : Array = color_array.duplicate()
	#sorted_array.sort()
	#var array_size : int = sorted_array.size()
	#var mid_index : float = array_size / 2
	#var mid_index2 : float = mid_index - 1
	#
	#if array_size % 2 == 1: #Odd number of indexes
		#return sorted_array[mid_index]
	#else:
		#var median1 : float = sorted_array[mid_index2]
		#var median2 : float = sorted_array[mid_index]
		#return (median1 + median2) / 2.0
