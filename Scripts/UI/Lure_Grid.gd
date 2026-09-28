extends GridContainer

@onready var inv_slot = preload("res://Scenes/UI/inv_slot.tscn")
var num_slots : int = 6


func _ready() -> void:
	for i in num_slots:
		var item = inv_slot.instantiate()
		add_child(item)
	
	fill_inventory()

func fill_inventory():
		for i in PlayerStats.dict_inventory:
			if PlayerStats.dict_inventory[i]["Type"] == "Lure":
				get_child(i).item_name = PlayerStats.dict_inventory[i]["Name"]
				get_child(i).item_description = PlayerStats.dict_inventory[i]["Description"]
				get_child(i).item_cost = PlayerStats.dict_inventory[i]["Cost"]
				get_child(i).get_node("Sprite2D").texture = PlayerStats.dict_inventory[i]["Texture"]

func _process(delta: float) -> void:
	pass
