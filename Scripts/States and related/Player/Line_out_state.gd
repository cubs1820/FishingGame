extends State

class_name LineOutState

var cast_dir : Vector2
var is_fish_caught : bool = false

func enter():
	var character = state_machine.get_parent()
	#FishSignals.fish_caught.connect(reel_on_fish_caught)
	if FishSignals.fish_caught.is_connected(reel_on_fish_caught):
		pass
	else:
		FishSignals.fish_caught.connect(reel_on_fish_caught)
	if FishSignals.fish_lost.is_connected(reel_on_fish_lost):
		pass
	else:
		FishSignals.fish_lost.connect(reel_on_fish_lost)
	character.velocity = character.velocity * Global.casting_grav
	Global.bobber_followable = true
	#print("Line out")

func get_cast_dir(dir) -> void:
	cast_dir = dir

func handle_input(_event : InputEvent) -> void:
	if Input.is_action_pressed("Reel"): # || is_fish_caught == true:
		state_machine.change_state("reelstate")

func reel_on_fish_caught(value) -> void:
	is_fish_caught = value

func reel_on_fish_lost() -> void:
	state_machine.change_state("reelstate")

func update(_delta : float):
	if is_fish_caught == true:
		#print("changing state")
		state_machine.change_state("reelstate")
