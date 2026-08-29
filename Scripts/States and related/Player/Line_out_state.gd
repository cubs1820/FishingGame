extends State

class_name LineOutState



var cast_dir : Vector2




func enter():
	var character = state_machine.get_parent()
	character.velocity = character.velocity * Global.casting_grav
	Global.bobber_followable = true
	
	#Global.bobber_scene.position = cast_dir
	#print("Line out")

func get_cast_dir(dir) -> void:
	cast_dir = dir

func handle_input(_event : InputEvent) -> void:
	if Input.is_action_pressed("Reel"):
		state_machine.change_state("reelstate")
