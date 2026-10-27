extends Resource

class_name Data


@export var num_fish_caught : int = 0
@export var largest_fish : float
@export var distance_traveled : float = 0.0
@export var cash_money : int = 50
@export var last_position : Vector2
@export var game_data : Data

@export var shops : Array = []
@export var translated_shop_pos : Array = []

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


func aggregate_player_data(fish_num, big_fish, traveled, cash, position, inv, map) -> Array:
	var save_array : Array = [fish_num, big_fish, traveled, cash, position, inv, map]
	return save_array

#func save_game(save_data : Data) -> void:
	##new_game = false
	#game_data = save_data
	#
	#print("Game saved to resource")
