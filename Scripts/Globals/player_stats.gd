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
	
}
