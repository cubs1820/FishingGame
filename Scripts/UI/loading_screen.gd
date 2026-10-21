extends Control

var game
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await RenderingServer.frame_post_draw
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func end_loading():
	#get_tree().change_scene_to_file("res://Scenes/main.tscn")
	pass
