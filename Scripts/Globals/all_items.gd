extends Node

var all_items = {
	"Bait": {
		"Can of Worms": {
			"Description": "Freshly gathered this morning",
			"Cost": 5,
			"Scene": load("res://Scenes/TackleShop/worm_can.tscn"),
			"Texture": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/WormCan.png"),
			"Uses": 3
		}
	},
	"Lure": {
		"White Rooster Tail": {
			"Description": "Good for almost any small fish",
			"Cost": 25,
			"Scene": load("res://Scenes/TackleShop/lure2.tscn"),
			"Texture": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/RoosterTail_WhiteV2.png")
			},
		"Green Rooster Tail": {
			"Description": "Good for almost any small fish",
			"Cost": 25,
			"Scene": load("res://Scenes/TackleShop/lure2.tscn"),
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

func get_item_data(cat : String, it : String) -> Array:
	var category = cat
	var item = it
	var dict_entry = all_items[category][item]
	var price = dict_entry["Cost"]
	var scene = dict_entry["Scene"]
	var texture = dict_entry["Texture"]
	var uses = dict_entry["Uses"]
	var item_data : Array = [category, item, price, scene, texture, uses]
	return item_data

#  Array organzied as [Category, Item, Price, Scene, Texture, Color]
func get_lure_data(cat : String, it : String) -> Array:
	var category = cat
	var item = it
	var dict_entry = all_items[category][item]
	var price = dict_entry["Cost"]
	var texture = dict_entry["Texture"]
	var scene = dict_entry["Scene"]
	var lure_data : Array = [category, item, price, scene, texture]
	return lure_data
