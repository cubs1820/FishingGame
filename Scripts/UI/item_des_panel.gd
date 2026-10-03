extends Panel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	InventoryGlobal.item_info.connect(get_item_name)
	InventoryGlobal.item_description.connect(get_item_des)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func get_item_name(_name):
	get_node("Item Name").text = _name

func get_item_des(des):
	get_node("Description").text = des
