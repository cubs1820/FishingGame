extends Control

@export var bait : PackedScene
@export var lure2 : PackedScene
@export var lure_container : HBoxContainer
@export var bait_container : HBoxContainer
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var player_money: Label = $Control3/Label

var max_items_per_row : int = 3

var this_shop_lure_inventory : Array = [0,0,0]
var this_shop_bait_inventory : Array = [1, 1, 1]


func _ready() -> void:
	animation_player.play("TransIn")
	
	for y in range(max_items_per_row): #0
		for i in range(ShopGlobal.shop_items.size() - 1):
			if this_shop_lure_inventory[y] == 0:
				var lure_scene = ShopGlobal.shop_items[this_shop_lure_inventory[y]]["Scene"]
				lure_container.add_child(lure_scene.instantiate())
				#print("Lure Scene: ", lure_scene)
			if this_shop_bait_inventory[y] == 1:
				var bait_scene = ShopGlobal.shop_items[this_shop_bait_inventory[y]]["Scene"]
				#print("Bait Scene: ", bait_scene)
				bait_container.add_child(bait_scene.instantiate())

func _process(delta: float) -> void:
	player_money.text = "Bazingas: " + str(PlayerStats.cash_money)

func _on_animation_player_animation_started(anim_name: StringName) -> void:
	if anim_name == "TransIn":
		Global.shopping = true
		
