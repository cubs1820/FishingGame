extends State

class_name LineInAir

# Use projectile formula to calculate the time in air to know when to change state
var character
var bob
var bob_init_pos
var bob_init_pos2
var mouse_pos : Vector2

func enter() -> void:
	print("Line in air")
	character = state_machine.get_parent()
	character.velocity = character.velocity * Global.GRAVITY
	
	character.add_child(Global.bobber_scene.instantiate())
	bob = character.get_child(4)
	bob_init_pos = character.get_child(2).get_child(0) # Right Pole Marker2d 
	bob_init_pos2 = character.get_child(2).get_child(1) # Left Pole Marker2d
	
	

func update(_delta) -> void:
	mouse_pos = get_viewport().get_mouse_position()
	
	if mouse_pos.x > 0:
		bob.global_position = bob_init_pos.global_position
	if mouse_pos.x < 0:
		bob.global_position = bob_init_pos2.global_position
