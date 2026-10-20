extends Control

class_name sell_lure

@export var lure : TextureRect
@onready var label: Label = $TextureRect/Label

@onready var texture_rect: TextureRect = $TextureRect


var hovering : bool

var item_data : Array = [] # Array organzied as [Category, Item, Price, Scene, Texture, Color]
var category
var item
var color
var price
var scene
var texture

func _ready() -> void:
	item_data = AllItems.get_lure_data("Lure", 0)
	category = item_data[0]
	item = item_data[1]
	price = item_data[2]
	scene = item_data[3]
	texture = item_data[4]
	
	label.text = str(price)
	lure.hide()

func _process(_delta):
	if lure.is_node_ready():
		lure.show()
	if is_mouse_over_lure():
		hovering = true
		lure.scale = Vector2(1.2, 1.2)
	else:
		hovering = false
		lure.scale = Vector2(1.0, 1.0)

func is_mouse_over_lure() -> bool:
	var mouse_pos = get_global_mouse_position()
	var sprite_rect: Rect2 = lure.get_global_transform() * lure.get_rect()
	
	return sprite_rect.has_point(mouse_pos)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton && event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed && hovering && flush(TestSaveload.map.game_data.cash_money) && ShopGlobal.green_rooster == false:
			if TestSaveload.map.game_data.dict_inventory[category].has("Green Rooster Tail"):
					print("You already own this")
					shake()
			else:
				TestSaveload.map.game_data.cash_money -= price
				TestSaveload.map.game_data.dict_inventory[category]["Green Rooster Tail"] = AllItems.all_items["Lure"][1]
				ShopGlobal.green_rooster = true
				self.queue_free()
			
		elif event.pressed && hovering:
			shake()

func flush(player_cash : int) -> bool:
	if player_cash >= price: return true
	else: return false

func shake() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(lure,"rotation_degrees", -15, 0.1)
	tween.tween_property(lure,"rotation_degrees", 30, 0.1)
	tween.tween_property(lure,"rotation_degrees", -30, 0.1)
	tween.tween_property(lure,"rotation_degrees", 15, 0.1)
	tween.tween_property(lure,"rotation_degrees", -1, 0.1)
