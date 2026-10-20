extends Resource

class_name MapResource

@export var map_path : String
@export var map_array : Array = []
@export var map_img : Texture2D
@export var game_data : Data

func save_map_to_resource(map: Array, img : Texture2D) -> void:
	map_array.append(map.duplicate(true))
	map_img = img
	
	print("map appended to save_slot")
