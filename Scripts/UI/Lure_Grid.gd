extends GridContainer

@onready var inv_slot = preload("res://Scenes/UI/lure_inv_slot.tscn")
var num_slots : int = 6
@onready var item_name: Label = $"../../Panel/Item Name"
@onready var description: Label = $"../../Panel/Description"
var empty_slots : Array = []


func _ready() -> void:
	for i in num_slots:
		var item = inv_slot.instantiate()
		add_child(item)
	
	fill_inventory()

func fill_inventory():
	for i in num_slots:
		get_child(i).item_name = ""
		get_child(i).item_description = ""
		get_child(i).item_cost = 0
		get_child(i).has_item = false
		get_child(i).slot_filled = false
	var i = 0
	for key in TestSaveload.map.game_data.dict_inventory["Lure"]:
		get_child(i).item_name = TestSaveload.map.game_data.dict_inventory["Lure"][key]["Name"]
		get_child(i).item_description = TestSaveload.map.game_data.dict_inventory["Lure"][key]["Description"]
		get_child(i).item_cost = TestSaveload.map.game_data.dict_inventory["Lure"][key]["Cost"]
		get_child(i).get_node("Sprite2D").texture = TestSaveload.map.game_data.dict_inventory["Lure"][key]["Texture"]
		get_child(i).has_item = true
		get_child(i).slot_filled = true
		i += 1
