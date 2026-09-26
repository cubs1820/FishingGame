extends Control

#@onready var lures: HBoxContainer = $TabContainer/Control/Lures
@onready var lures: HBoxContainer = $Control/Lures







func _ready() -> void:
	var lure_scene = AllItems.all_items["Lure"]["Rooster Tail"]["Scene"]
	for i in PlayerStats.color.size():
		var texrect = TextureRect.new()
		var lure_color = PlayerStats.color[i]
		match lure_color:
			"White":
				texrect.texture = AllItems.all_items["Lure"]["Rooster Tail"]["Color"]["White"]
				lures.add_child(texrect)
				
			"Green":
				texrect.texture = AllItems.all_items["Lure"]["Rooster Tail"]["Color"]["Green"]
				lures.add_child(texrect)
		texrect.custom_minimum_size = Vector2(50,150)
		#add for loop section that puts the first 6 lures in the top box then the following 6 in the bottom box
		#texrect.custom_maximum_size = Vector2(100,150)



func _process(delta: float) -> void:
	pass
