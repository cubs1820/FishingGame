extends PanelContainer

@onready var map_button: Button = $"HBoxContainer/Map Button"
@onready var inventory: Button = $HBoxContainer/Inventory
@onready var quest_log: Button = $"HBoxContainer/Quest Log"

var arr : Array = []

var inv_down : bool = false

func _ready() -> void:
	arr = [map_button, inventory, quest_log]

func _process(_delta: float) -> void:
	is_hovered()
	#for i in arr.size():
		#var child
	if map_button.is_hovered():
		map_button.get_child(0).scale = Vector2(1.2, 1.2)
	else:
		map_button.get_child(0).scale = Vector2(1, 1)

func is_hovered() -> void:
	for i in arr.size():
		#var child
		if arr[i].is_hovered() && inv_down == true:
			arr[i].get_child(0).scale = Vector2(1, 1)
		if arr[i].is_hovered():
			arr[i].get_child(0).scale = Vector2(1.2, 1.2)
		else:
			arr[i].get_child(0).scale = Vector2(1, 1)

func _on_map_button_pressed() -> void:
	pass


func _on_inventory_pressed() -> void:
	if Global.inventory_open == false:
		add_child(Global.inventory_scene.instantiate())


func _on_inventory_button_down() -> void:
	inv_down = true
	inventory.scale = Vector2(1, 1)


func _on_inventory_button_up() -> void:
	inv_down = false
	inventory.scale = Vector2(1, 1)


func _on_quest_log_pressed() -> void:
	pass
