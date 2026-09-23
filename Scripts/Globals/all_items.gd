extends Node

var all_items = {
	"Bait": {
		"Can of Worms": {
			"Cost": 5,
			"Scene": load("res://Scenes/TackleShop/worm_can.tscn"),
			"Texture": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/WormCan.png")
		}
	},
	"Lure": {
		"Rooster Tail": {
			"Cost": 25,
			"Color": {
				"White": {
					"Scene": load("res://Scenes/TackleShop/lure2.tscn"),
					"Texture": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/RoosterTail_WhiteV2.png")
				},
				"Green": {
					"Scene": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/RoosterTail_Green.png"),
					"Texture": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/RoosterTail_Green.png")
				}
			}
				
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
	var item_data : Array = [category, item, price, scene, texture]
	return item_data

#  Array organzied as [Category, Item, Price, Scene, Texture, Color]
func get_lure_data(cat : String, it : String, col : String) -> Array:
	var category = cat
	var item = it
	var color = col
	var dict_entry = all_items[category][item]
	var price = dict_entry["Cost"]
	var texture = dict_entry["Color"][color]["Texture"]
	var scene = dict_entry["Color"][color]["Scene"]
	var lure_data : Array = [category, item, price, scene, texture, color]
	return lure_data
