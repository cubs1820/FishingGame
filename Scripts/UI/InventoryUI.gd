extends Control
@onready var lures: GridContainer = $TabContainer/Lures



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



func _process(delta: float) -> void:
	pass
