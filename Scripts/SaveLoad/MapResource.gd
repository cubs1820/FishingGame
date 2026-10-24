extends Resource

class_name MapResource

@export var map_path : String
@export var map_array : Array = []
@export var map_texture : Texture2D
@export var game_data : Data
@export var img : Image

func save_map_to_resource(map: Array, texture : Texture2D, image : Image) -> void:
	map_array.append(map.duplicate(true))
	map_texture = texture
	img = image
	print("map appended to save_slot")
