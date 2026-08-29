extends FishState

class_name FishHooked

@onready var fish: CharacterBody2D = $"../.."
var topdeck
var main
var player

func enter():
	print("hooked")
	topdeck = Global.top_deck.instantiate()
	player = get_tree().get_first_node_in_group("Player")
	main = get_tree().get_first_node_in_group("Main")
	main.add_child(topdeck)
	topdeck.set_rotation_degrees(0)
	topdeck.global_position = player.global_position
	print("Added")
	
	fish.velocity = Vector2.ZERO

func exit():
	pass

func update(_delta : float):
	pass

func _physics_update(_delta: float) -> void:
	pass

func handle_input(_event : InputEvent):
	pass



# When fish types are more fleshed out check the lure type in hesitation phase
