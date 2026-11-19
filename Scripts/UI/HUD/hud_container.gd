extends PanelContainer

@onready var map_button: Button = $"HBoxContainer/Map Button"
@onready var inventory: Button = $HBoxContainer/Inventory
@onready var quest_log: Button = $"HBoxContainer/Quest Log"

var arr : Array = []


func _ready() -> void:
	SignalBus.m_key_pressed.connect(_on_map_button_pressed)
	arr = [map_button, inventory, quest_log]

func _process(_delta: float) -> void:
	is_hovered()

func is_hovered() -> void:
	for i in arr.size():
		if arr[i].is_hovered():
			arr[i].get_child(0).scale = Vector2(1.2, 1.2)
		else:
			arr[i].get_child(0).scale = Vector2(1, 1)

# Inventory
func _on_inventory_pressed() -> void:
	if Global.inventory_open == true:
		#var inv = get_tree().get_first_node_in_group("Inventory")
		SignalBus.inv_key_pressed.emit()
		Global.inventory_open = false
	elif Global.inventory_open == false:
		var inv = Global.inventory_scene.instantiate()
		add_child(inv)
		inv.add_to_group("Inventory")
		Global.inventory_open = true

func _on_inventory_button_down() -> void:
	inventory.get_child(0).position.y += 5

func _on_inventory_button_up() -> void:
	inventory.get_child(0).position.y -= 5

# Quest Log
func _on_quest_log_pressed() -> void:
	pass

func _on_quest_log_button_down() -> void:
	quest_log.get_child(0).position.y += 5

func _on_quest_log_button_up() -> void:
	quest_log.get_child(0).position.y -= 5

# Map
func _on_map_button_pressed() -> void:
	if Global.map_open == true:
		var map_popup = get_tree().get_first_node_in_group("Map")
		map_popup.queue_free()
		Global.map_open = false
	elif Global.map_open == false:
		var map_popup = Global.map_popup_scene.instantiate()
		add_child(map_popup)
		map_popup.add_to_group("Map")
		Global.map_open = true
	

func _on_map_button_button_down() -> void:
	map_button.get_child(0).position.y += 5

func _on_map_button_button_up() -> void:
	map_button.get_child(0).position.y -= 5
