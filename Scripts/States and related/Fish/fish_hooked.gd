extends FishState

class_name FishHooked

@onready var fish: CharacterBody2D = $"../.."
var topdeck
var main
var player
var card_game_ready : bool = false

func enter():
	print("hooked")
	if FishSignals.game_tied.is_connected(reinstantiate_minigame):
		pass
	else:
		FishSignals.game_tied.connect(reinstantiate_minigame)
	card_game_ready = true
	FishSignals.minigame_ready.emit(card_game_ready)
	
	topdeck = Global.top_deck.instantiate()
	topdeck.hooked_fish = fish
	#topdeck.draw_cards()
	player = get_tree().get_first_node_in_group("Player")
	main = get_tree().get_first_node_in_group("Main")
	main.add_child(topdeck)
	topdeck.set_rotation_degrees(0)
	topdeck.global_position = player.global_position
	
	
	fish.velocity = Vector2.ZERO

func exit():
	pass

func update(_delta : float):
	pass

func _physics_update(_delta: float) -> void:
	pass

func handle_input(_event : InputEvent):
	pass

func reinstantiate_minigame(game_result):
	if game_result == "Tie":
		#main.remove_child(topdeck)
		topdeck.queue_free()
		
		#main.add_child(topdeck)

# When fish types are more fleshed out check the lure type in hesitation phase
