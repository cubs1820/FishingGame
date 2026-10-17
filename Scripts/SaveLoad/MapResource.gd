extends Resource

class_name MapResource

@export var save_slots : Array = []


func get_save_count() -> int:
	return save_slots.size()

func is_full() -> bool:
	return save_slots.size() > 0

func save_map_to_resource(map: Array) -> void:
	save_slots.append(map.duplicate(true))
	print("map appended to save_slot")
