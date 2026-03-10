extends Node2D

var map_array : Array
var pixel_color : Array
var noise_map : Image = Image.load_from_file("res://Assets/Sprites/Environment/Noise Maps/NoiseMap1.png")

#var image_data = noise_map.get_data()

var map_w : int = noise_map.get_width()
var map_h : int = noise_map.get_height()



func _ready():
	#map_array.resize(map_w * map_h)
	
	grab_pixel_color()
	#print(map_array[1])
	print(map_array[1][1])

func grab_pixel_color() -> void:
	for y in range(map_h):
		for x in range(map_w):
			var color = noise_map.get_pixel(x, y)
			pixel_color.append(color)
			map_array.append(pixel_color[x])

func generate_tilemap() -> void:
	var truncd_color_value : float
	for x in range(map_array.size()):
		truncd_color_value = snappedf(map_array[x][0], 0.01)
	
