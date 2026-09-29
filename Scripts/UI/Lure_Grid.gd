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
	
	if PlayerStats.dict_inventory["Lure"].is_empty():
		for i in num_slots:
			get_child(i).item_name = ""
			get_child(i).item_description = ""
			get_child(i).item_cost = 0
			get_child(i).has_item = false
	else:
		for i in PlayerStats.dict_inventory["Lure"]:
			get_child(i).item_name = PlayerStats.dict_inventory["Lure"][i]["Name"]
			get_child(i).item_description = PlayerStats.dict_inventory["Lure"][i]["Description"]
			get_child(i).item_cost = PlayerStats.dict_inventory["Lure"][i]["Cost"]
			get_child(i).get_node("Sprite2D").texture = PlayerStats.dict_inventory["Lure"][i]["Texture"]
			get_child(i).has_item = true
		
		#item_name.text = get_child(i).item_name
		#description.text = get_child(i).item_description

func _process(delta: float) -> void:
	pass
