extends Node

var all_items = {
	"Bait": {
		0: {
			"Uses": 3,
			"Cost": 5,
			"Amount": 1,
			"Type": "Bait",
			"Name": "Can of Worms",
			"Description": "Gathered this morning, 3 per can",
			"Scene": load("res://Scenes/TackleShop/worm_can.tscn"),
			"Texture": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/WormCan.png"),
		}
	},
	"Lure": {
		0: {
			"Cost": 25,
			"Type": "Lure",
			"Name": "White Rooster Tail",
			"Description": "Good for almost any small fish",
			"Scene": load("res://Scenes/TackleShop/WhiteRooster.tscn"),
			"Texture": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/RoosterTail_WhiteV2.png")
			},
		1: {
			"Cost": 25,
			"Type": "Lure",
			"Name": "Green Rooster Tail",
			"Description": "Good for almost any small fish",
			"Scene": load("res://Scenes/TackleShop/GreenRooster.tscn"),
			"Texture": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/RoosterTail_Green.png")
		}
			
		},
	"Bobber": {
		
	},
	"Pole": {
		
	},
	"Boat": {
		
	},
	"Fish": {
		
	},
}

func get_item_data(cat : String, ind : int) -> Array:
	var category = cat
	var index = ind
	var dict_entry = all_items[category][index]
	var price = dict_entry["Cost"]
	var scene = dict_entry["Scene"]
	var texture = dict_entry["Texture"]
	var uses = dict_entry["Uses"]
	var item_data : Array = [category, index, price, scene, texture, uses]
	return item_data

#  Array organzied as [Category, Item, Price, Scene, Texture, Color]
func get_lure_data(cat : String, ind : int) -> Array:
	var category = cat
	var index = ind
	var dict_entry = all_items[category][ind]
	var price = dict_entry["Cost"]
	var texture = dict_entry["Texture"]
	var scene = dict_entry["Scene"]
	var lure_data : Array = [category, index, price, scene, texture]
	return lure_data
