extends AnimatedSprite2D

@onready var pole: AnimatedSprite2D = $"."


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	look_at(mouse_pos)

#func _input(event): 
	#if event is InputEventMouseButton:
		#pole.play()
