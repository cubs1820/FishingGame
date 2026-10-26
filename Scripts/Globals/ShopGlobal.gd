extends Node

var white_rooster : bool = false
var green_rooster : bool = false
var shops : Array = []
var translated_shop_pos : Array = []
var finished_spawning_shops = false

var shop_items = {
	0: {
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
	1: {
		"Name": "Can of Worms",
		"Type": "Bait",
		"Scene": load("res://Scenes/TackleShop/worm_can.tscn"),
		"Cost": 5,
	}
}
