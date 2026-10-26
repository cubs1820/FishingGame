extends Resource

class_name MapResource

@export var map_path : String
@export var map_array : Array = []
@export var map_texture : Texture2D
@export var game_data : Data
@export var img : Image


@export var shops : Array = []
@export var translated_shop_pos : Array = []


func save_map_to_resource(map: Array, texture : Texture2D, image : Image, data : Data) -> void:
	map_array.append(map.duplicate(true))
	map_texture = texture
	img = image
	game_data = data
	print("map appended to save_slot")

func save_game(data : Data) -> void:
	game_data = data
