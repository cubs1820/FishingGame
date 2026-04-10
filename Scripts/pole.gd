extends AnimatedSprite2D

@onready var player: CharacterBody2D = $".."

@onready var pole: AnimatedSprite2D = $"."
var rangex : float
var rangey : float


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	if mouse_pos.x < player.position.x:
		pole.flip_v = true
		pole.offset.x = -7
	else:
		pole.flip_v = false
		pole.offset.x = -10
	look_at(mouse_pos)
	


#func cast_loc(mouse_pos : Vector2): 
	#var cast_point : Vector2 = mouse_pos
	#
#
#
#func _input(event): 
	#if Input.is_action_pressed("Cast"):
		#cast_loc(event.position)
