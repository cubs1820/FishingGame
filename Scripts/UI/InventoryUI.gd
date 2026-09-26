extends Control

#@onready var lures: HBoxContainer = $TabContainer/Control/Lures
#@onready var lures: HBoxContainer = $Control/Lures

@onready var lures: Control = $TabContainer/Lures
@onready var bait: Control = $TabContainer/Bait






func _ready() -> void:
	var lure_child_nodes : int = lures.get_child_count()
	var lure_scene = AllItems.all_items["Lure"]["Rooster Tail"]["Scene"]
	for i in PlayerStats.color.size():
		var texrect = TextureRect.new()
		var lure_color = PlayerStats.color[i]
		
		for y in lure_child_nodes:
			var panel_node = lures.get_child(y)
			if panel_node.get_child_count() == 0:
				match lure_color:
					"White":
						texrect.texture = AllItems.all_items["Lure"]["Rooster Tail"]["Color"]["White"]
						panel_node.add_child(texrect)
					"Green":
						texrect.texture = AllItems.all_items["Lure"]["Rooster Tail"]["Color"]["Green"]
						panel_node.add_child(texrect)
		#texrect.custom_minimum_size = Vector2(75,200)
		#texrect.position.y  += 40
		#add for loop section that puts the first 6 lures in the top box then the following 6 in the bottom box



func _process(delta: float) -> void:
	pass
