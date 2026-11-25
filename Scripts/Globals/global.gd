extends Node

var tilesize : int = 16

var mapw : int = 1000

var maph : int = 1000

var GRAVITY : float = 0.99

var casting_grav : float = 0.95

var bobber_scene = preload("res://Scenes/bobber.tscn")

var line_arr : PackedVector2Array = []

var fishline_pre = preload("res://Scenes/Rope/fish_line.tscn").instantiate()

var pole = preload("res://Scenes/pole.tscn")#.instantiate()

const pole2 = preload("res://Scenes/pole2.tscn")

const pole3 = preload("res://Scenes/pole3.tscn")

var player = preload("res://Scenes/player.tscn").instantiate()

var state_machine = preload("res://Scenes/state_machine.tscn").instantiate()

var menu_open : bool = false

var temp_fish = preload("res://Scenes/Fish Scenes/fish.tscn")

var rand_fish_test = preload("res://Scenes/Fish Scenes/small_medium_fish.tscn")

var bobber_followable :  bool = true

var all_water_tiles : Array = []

var top_deck = preload("res://Scenes/Minigames/top_of_deck2.tscn")

var fish_already_interested : bool = false

var tackle_shop = preload("res://Scenes/TackleShop/tackle_shop_sprite.tscn")

var shopping : bool = false

var inventory_scene = preload("res://Scenes/UI/inventory.tscn")

var inventory_open : bool = false

var map_popup_scene = preload("res://Scenes/UI/map_popup.tscn")

var map_open : bool = false

var moving : bool = false

var in_game_menu_scene = preload("res://Scenes/UI/in_game_menu.tscn")

var sushi_shop_scene = preload("res://Scenes/SushiShop/sushi_shop.tscn")
