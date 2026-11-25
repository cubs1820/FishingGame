extends Resource

class_name MapResource

@export var map_path : String = TestSaveload.MAP_PATH + TestSaveload.new_map_path
@export var map_array : Array = []
@export var map_texture : Texture2D

@export var new_game : bool = true
@export var num_fish_caught : int = 0
@export var largest_fish : float
@export var distance_traveled : float = 0.0
@export var cash_money : int = 50
@export var last_position : Vector2

# Tackle shops
@export var shops : Array = []
@export var translated_shop_pos : Array = []

# Sushi Shops
@export var sushi_shops : Array = []
@export var translated_sushi_shops : Array = []

@export var dict_inventory = {
	"Lure": {
	},
	"Bait": {
			"Can of Worms": {
				"Uses": 3,
				"Cost": 5,
				"Amount": 3,
				"Type": "Bait",
				"Name": "Can of Worms",
				"Description": "Gathered this morning, 3 per can",
				"Scene": load("res://Scenes/TackleShop/worm_can.tscn"),
				"Texture": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/WormCan.png"),
			},
		},
	"Fish": {
		0: {
			"Species": "blah",
			"Length": 1,
			"Weight": 1,
		},
	}
}


# Used in map generation to save the generated map to the new resource
func save_map_to_resource(map: Array, texture : Texture2D) -> void:
	map_array.append(map.duplicate(true))
	map_texture = texture
	print("map appended to save_slot")
