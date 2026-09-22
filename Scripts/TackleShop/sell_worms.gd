extends Control

class_name sell_worms

@export var bait : TextureRect
@onready var label: Label = $TextureRect/Label

var hovering : bool
var price : int

func _ready() -> void:
	price = ShopGlobal.shop_items[1]["Cost"]
	label.text = str(price)
	bait.hide()

func _process(_delta):
	if bait.is_node_ready():
		bait.show()
	if is_mouse_over_lure():
		hovering = true
		bait.scale = Vector2(1.2, 1.2)
	else:
		hovering = false
		bait.scale = Vector2(1.0, 1.0)

func is_mouse_over_lure() -> bool:
	var mouse_pos = get_global_mouse_position()
	#var sprite_rect = Rect2(lure.global_position, lure.texture.get_size())
	var sprite_rect: Rect2 = bait.get_global_transform() * bait.get_rect()
	
	return sprite_rect.has_point(mouse_pos)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton && event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed && hovering && flush(PlayerStats.cash_money):
			PlayerStats.cash_money -= price
			PlayerStats.inventory[PlayerStats.inventory.size() + 1] = ShopGlobal.shop_items[1]
			print(PlayerStats.inventory)
			self.queue_free()
		elif event.pressed && hovering:
			var tween = get_tree().create_tween()
			tween.tween_property(bait,"rotation_degrees", -15, 0.1)
			tween.tween_property(bait,"rotation_degrees", 30, 0.1)
			tween.tween_property(bait,"rotation_degrees", -30, 0.1)
			tween.tween_property(bait,"rotation_degrees", 15, 0.1)
			tween.tween_property(bait,"rotation_degrees", -1, 0.1)

func flush(player_cash : int) -> bool:
	if player_cash >= price: return true
	else: return false
