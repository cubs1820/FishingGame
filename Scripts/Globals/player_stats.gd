extends Node


var num_fish_caught : int = 0
var largest_fish : float
var distance_traveled : float = 0.0
var cash_money : int = 50
var last_position : Vector2

var fish_inventory : Array = []
var worms : int = 0
var grubs : int = 0
var bait_inventory : Array[int] = [worms, grubs]
var color : Array = ["White", "Green", "Green", "Green", "Green", "Green"]
var rooster_tails : Array[Array] = [color]
var lure_inventory: Array[Array] = [rooster_tails]

var master_inventory : Array[Array] = [lure_inventory, bait_inventory, fish_inventory]

var dict_inventory = {
	"Lure": {
		0: {
		"Cost": 25,
		"Type": "Lure",
		"Name": "White Rooster Tail",
		"Description": "Good for almost any small fish",
		"Scene": load("res://Scenes/TackleShop/lure2.tscn"),
		"Texture": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/RoosterTail_WhiteV2.png")
		},
		1: {
		"Cost": 25,
		"Type": "Lure",
		"Name": "White Rooster Tail",
		"Description": "Good for almost any small fish",
		"Scene": load("res://Scenes/TackleShop/lure2.tscn"),
		"Texture": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/RoosterTail_WhiteV2.png")
		},
	},
	"Bait": {
		0: {
		"Uses": 3,
		"Cost": 5,
		"Amount": 1,
		"Type": "Bait",
		"Name": "Can of Worms",
		"Description": "Freshly gathered this morning",
		"Scene": load("res://Scenes/TackleShop/worm_can.tscn"),
		"Texture": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/WormCan.png")
		},
		1: {
		"Uses": 3,
		"Cost": 5,
		"Amount": 1,
		"Type": "Bait",
		"Name": "Can of Worms",
		"Description": "Freshly gathered this morning",
		"Scene": load("res://Scenes/TackleShop/worm_can.tscn"),
		"Texture": load("res://Assets/Sprites/Environment/TackleShop/Lures and Bait/WormCan.png")
		}
	}
}
