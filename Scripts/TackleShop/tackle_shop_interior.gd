extends Control

@export var bait : PackedScene
@export var lure2 : PackedScene
@export var lure_container : HBoxContainer
@export var bait_container : HBoxContainer
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var player_money: Label = $Control3/Label

var max_items_per_row : int = 3

var this_shop_lure_inventory : Array = [1,0,1]
var this_shop_bait_inventory : Array = [1, 1, 1]


func _ready() -> void:
	animation_player.play("TransIn")
	
	for i in this_shop_lure_inventory.size(): # put this somewhere else when making shops have unique inventories
		var rando : int = randi_range(0, 1)
		if rando == 0:
			this_shop_lure_inventory[i] = rando
		if rando == 1:
			this_shop_lure_inventory[i] = rando
	for y in range(max_items_per_row): 
		match this_shop_lure_inventory[y]:
			0:
				var lure_scene = ShopGlobal.shop_items[0][0]["Scene"]
				lure_container.add_child(lure_scene.instantiate())
			1:
				var lure_scene = ShopGlobal.shop_items[0][1]["Scene"]
				lure_container.add_child(lure_scene.instantiate())
		if this_shop_bait_inventory[y] == 1:
			var bait_scene = ShopGlobal.shop_items[this_shop_bait_inventory[y]]["Scene"]
			bait_container.add_child(bait_scene.instantiate())

func _process(_delta: float) -> void:
	player_money.text = "Bazingas: " + str(TestSaveload.map.game_data.cash_money)

func _on_animation_player_animation_started(anim_name: StringName) -> void:
	if anim_name == "TransIn":
		Global.shopping = true
