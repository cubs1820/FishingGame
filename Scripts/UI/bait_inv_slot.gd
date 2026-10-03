extends Control


var item_name = ""
var item_description = ""
var item_cost = 0
var item_count = 0
var has_item = false
var item_hovered = false
var sprite_scale : Vector2

func _ready() -> void:
	
	sprite_scale = get_node("Sprite2D").scale



func _process(_delta: float) -> void:
	if has_item == true:
		get_node("Sprite2D").show()
		get_node("Count").text = str(item_count)
		get_node("Count").show()
	
	if has_item == false:
		get_node("Sprite2D").hide()
		get_node("Count").hide()
		get_node("Glow").hide()
	
	if item_hovered == true:
		get_node("Sprite2D").scale = Vector2(sprite_scale.x * 1.2, sprite_scale.y * 1.2)
	
	if item_hovered == false:
		get_node("Sprite2D").scale = Vector2(sprite_scale.x * 1.0, sprite_scale.y * 1.0)
	
	if has_item == true && item_hovered == true:
		get_node("Glow").show()
	
	if has_item == true && item_hovered == false:
		get_node("Glow").hide()


func _on_mouse_entered() -> void:
	item_hovered = true
	InventoryGlobal.item_info.emit(item_name)
	InventoryGlobal.item_description.emit(item_description)


func _on_mouse_exited() -> void:
	item_hovered = false
	InventoryGlobal.item_info.emit("")
	InventoryGlobal.item_description.emit("")
