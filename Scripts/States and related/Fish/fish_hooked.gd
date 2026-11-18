extends FishState

class_name FishHooked

@onready var fish: CharacterBody2D = $"../.."
var topdeck
var main
var player
var card_game_ready : bool = false
var bobber : RigidBody2D

func enter():
	Global.fish_already_interested = true
	card_game_ready = true
	FishSignals.minigame_ready.emit(card_game_ready)
	if FishSignals.fish_caught.is_connected(on_fish_caught):
		pass
	else:
		FishSignals.fish_caught.connect(on_fish_caught)
	if FishSignals.fish_lost.is_connected(on_fish_lost):
		pass
	else:
		FishSignals.fish_lost.connect(on_fish_lost)
	
	topdeck = Global.top_deck.instantiate()
	topdeck.get_child(0).hooked_fish = fish
	player = get_tree().get_first_node_in_group("Player")
	main = get_tree().get_first_node_in_group("Main")
	bobber = get_tree().get_first_node_in_group("Bobber")
	main.add_child(topdeck)
	topdeck.get_child(0).global_position = player.global_position - Vector2(640, 360)
	
	fish.velocity = Vector2.ZERO

func exit():
	pass

func update(_delta : float):
	pass

func _physics_update(_delta: float) -> void:
	pass

func handle_input(_event : InputEvent):
	pass

func reinstantiate_minigame(_game_result):
	
	pass

func on_fish_caught(value) -> void:
	if value == true:
		TestSaveload.map.num_fish_caught += 1
		fish_state_machine.change_state("FishReelingIn")
# When fish types are more fleshed out check the lure type in hesitation phase

func on_fish_lost() -> void:
	fish_state_machine.change_state("FishIdle")
#Maybe add an escape state that has the fish swim away quickly or swim away a certain distance an despawn
