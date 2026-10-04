extends Node


var num_fish_caught : int = 0
var largest_fish : float
var distance_traveled : float = 0.0
var cash_money : int = 50
var last_position : Vector2

var dict_inventory = {
	"Lure": {
		#"White Rooster Tail": {
			#"Cost": 25,
			#"Type": "Lure",
			#"Name": "White Rooster Tail",
			#"Description": "Good for almost any small fish",
			#"Scene": load("res://Scenes/TackleShop/WhiteRooster.tscn"),
			#"Texture": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/RoosterTail_WhiteV2.png")
		#},
		#"Green Rooster Tail": {
			#"Cost": 25,
			#"Type": "Lure",
			#"Name": "Green Rooster Tail",
			#"Description": "Good for almost any small fish",
			#"Scene": load("res://Scenes/TackleShop/GreenRooster.tscn"),
			#"Texture": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/RoosterTail_Green.png")
		#},
	},
	"Bait": {
			"Can of Worms": {
				"Uses": 3,
				"Cost": 5,
				"Amount": 1,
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
