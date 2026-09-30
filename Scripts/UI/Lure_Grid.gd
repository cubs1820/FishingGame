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
	for key in PlayerStats.dict_inventory["Lure"]:
		get_child(i).item_name = PlayerStats.dict_inventory["Lure"][key]["Name"]
		get_child(i).item_description = PlayerStats.dict_inventory["Lure"][key]["Description"]
		get_child(i).item_cost = PlayerStats.dict_inventory["Lure"][key]["Cost"]
		get_child(i).get_node("Sprite2D").texture = PlayerStats.dict_inventory["Lure"][key]["Texture"]
		get_child(i).has_item = true
		get_child(i).slot_filled = true
		i += 1


func _process(delta: float) -> void:
	pass

#for i in PlayerStats.dict_inventory["Lure"].size():
				#if empty_slots.has(key):
					#get_child(i).item_name = PlayerStats.dict_inventory["Lure"][key]["Name"]
					#get_child(i).item_description = PlayerStats.dict_inventory["Lure"][key]["Description"]
					#get_child(i).item_cost = PlayerStats.dict_inventory["Lure"][key]["Cost"]
					#get_child(i).get_node("Sprite2D").texture = PlayerStats.dict_inventory["Lure"][key]["Texture"]
					#get_child(i).has_item = true
					#get_child(i).slot_filled = true
