extends State

class_name LineOutState

var cast_dir : Vector2

func enter():
	var character = state_machine.get_parent()
	#FishSignals.fish_caught.connect(reel_on_fish_caught)
	if FishSignals.fish_caught.is_connected(reel_on_fish_caught):
		pass
	else:
		FishSignals.fish_caught.connect(reel_on_fish_caught)
	character.velocity = character.velocity * Global.casting_grav
	Global.bobber_followable = true
	print("Line out")

func get_cast_dir(dir) -> void:
	cast_dir = dir

func handle_input(_event : InputEvent) -> void:
	if Input.is_action_pressed("Reel"):
		state_machine.change_state("reelstate")

func reel_on_fish_caught(value) -> void:
	print(value)
	if value == true:
		Input.action_press("Reel")
