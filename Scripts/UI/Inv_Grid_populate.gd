extends GridContainer

@onready var inv_slot = preload("res://Scenes/UI/inv_slot.tscn")
var num_slots : int = 6
@onready var gc: GridContainer = $"."





func _ready() -> void:
	for i in num_slots:
		var item = inv_slot.instantiate()
		add_child(item)
	
	fill_inventory()

func fill_inventory():
	for i in PlayerStats.lure_inventory.size():
		get_child(i).item_name = PlayerStats.color[i]

func _process(delta: float) -> void:
	pass




#var lure_scene = AllItems.all_items["Lure"]["Rooster Tail"]["Scene"]
	#for i in PlayerStats.color.size():
		##var texrect = TextureRect.new()
		#var lure_color = PlayerStats.color[i]
		#match lure_color:
			#"White":
				#gc.add_child(inv_slot.instantiate())
				#inv_slot.set_texture1(AllItems.all_items["Lure"]["Rooster Tail"]["Color"]["White"])
			#"Green":
				#gc.add_child(inv_slot.instantiate())
				##inv_slot = AllItems.all_items["Lure"]["Rooster Tail"]["Color"]["Green"]
				#inv_slot.set_texture1(AllItems.all_items["Lure"]["Rooster Tail"]["Color"]["Green"])
