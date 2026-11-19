extends CanvasLayer

var game
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#await RenderingServer.frame_post_draw
	var rand : int
	rand = randi_range(0, 10)
	print(rand)
	if rand > 10:
		$Panel/TextureRect.show()
		$Panel/Fish.show()
		$Panel/Fish2.hide()
		$AnimationPlayer.play("spin")
	else:
		$AnimationPlayer2.play("spin2")
