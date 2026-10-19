extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/UI/main_menu.tscn")

# Learn how to make saves, make a save map button, instead of the game starting when clicking play,
# have another menu pop up to pick a save/uplayed map, save
