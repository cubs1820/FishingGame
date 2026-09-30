extends GridContainer

@onready var inv_slot = preload("res://Scenes/UI/lure_inv_slot.tscn")
var num_slots : int = 6
@onready var item_name: Label = $"../../Panel/Item Name"
@onready var description: Label = $"../../Panel/Description"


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
	
	for key in PlayerStats.dict_inventory["Lure"]:
		if PlayerStats.dict_inventory["Lure"][key].is_empty():
			for i in num_slots: # Have to make it so that if the first dictionary slot is empty and the second
				get_child(i).item_name = "" # is filled, the filled slot appears in the first inventory display
				get_child(i).item_description = ""
				get_child(i).item_cost = 0
				get_child(i).has_item = false
		else:
			for i in PlayerStats.dict_inventory["Lure"].size():
				get_child(i).item_name = PlayerStats.dict_inventory["Lure"][key]["Name"]
				get_child(i).item_description = PlayerStats.dict_inventory["Lure"][key]["Description"]
				get_child(i).item_cost = PlayerStats.dict_inventory["Lure"][key]["Cost"]
				get_child(i).get_node("Sprite2D").texture = PlayerStats.dict_inventory["Lure"][key]["Texture"]
				get_child(i).has_item = true


func _process(delta: float) -> void:
	pass
