extends Control

class_name sell_lure

@export var lure : TextureRect
@onready var label: Label = $TextureRect/Label

var hovering : bool
var price : int = ShopGlobal.shop_items[0]["Cost"]

func _ready() -> void:
	label.text = str(price)

func _process(_delta):
	if is_mouse_over_lure():
		hovering = true
		lure.scale = Vector2(1.2, 1.2)
	else:
		hovering = false
		lure.scale = Vector2(1.0, 1.0)

func is_mouse_over_lure() -> bool:
	var mouse_pos = get_global_mouse_position()
	#var sprite_rect = Rect2(lure.global_position, lure.texture.get_size())
	var sprite_rect: Rect2 = lure.get_global_transform() * lure.get_rect()
	
	return sprite_rect.has_point(mouse_pos)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton && event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed && hovering:
			if PlayerStats.cash_money >= price:
				PlayerStats.cash_money -= price
				PlayerStats.inventory[PlayerStats.inventory.size() + 1] = ShopGlobal.shop_items[0]
				print(PlayerStats.inventory)
			self.queue_free()
			# add store logic here later
			
			
