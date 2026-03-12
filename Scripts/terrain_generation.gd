extends Node2D

var map_array : Array = []
var pixel_color : Array = []
var noise_map : Image = Image.load_from_file("res://Assets/Sprites/Environment/Noise Maps/Noise_Map1152x648.png")
var sorted_array : Array

#var image_data = noise_map.get_data()

var map_w : int = noise_map.get_width()
var map_h : int = noise_map.get_height()

var median1 : float
var median2 : float

var median : float

func _ready():
	#map_array.resize(map_w * map_h)
	#median = calculate_median(pixel_color)
	grab_pixel_color()
	generate_tilemap()
	
	#var sorted_array : Array = color_array.duplicate()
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
		
	#print(pixel_color)
	#print(map_array)
	#print(pixel_color.size())
	#print(map_array[1][1])

func grab_pixel_color() -> void:
	for y in range(map_h):
		for x in range(map_w):
			var color = noise_map.get_pixel(x, y)
			var color_value : float = color.b #taking the blue color value, RGB values are all the same for the noise map pixels
			
			pixel_color.append(snappedf(color_value, 0.01))
			
			if pixel_color.size() == map_w:
				map_array.append(pixel_color.duplicate())
				sorted_array = pixel_color.duplicate()
				pixel_color.clear()
	

func generate_tilemap() -> void:
	for x in range(map_array.size()):
		for y in range(map_array[x].size()):
			if map_array[x][y] > median:
				#Water Tile
				$TileMapLayer.set_cell(Vector2i(x,y), 2, Vector2i(0,0), 0)
			elif map_array[x][y] < median:
				#Land Tile
				$TileMapLayer.set_cell(Vector2i(x,y), 0, Vector2i(0,0), 0)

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
