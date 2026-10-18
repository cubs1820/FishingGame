extends Resource

class_name MapResource

@export var save_slots : Array = []
@export var map_img : Texture2D

func save_map_to_resource(map: Array, img : Texture2D) -> void:
	save_slots.append(map.duplicate(true))
	map_img = img
	
	print("map appended to save_slot")
