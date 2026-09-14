extends FishState

class_name FishReelingIn

@onready var fish: CharacterBody2D = $"../.."
var bobber : RigidBody2D

func enter():
	#print("FishReeling")
	bobber = get_tree().get_first_node_in_group("Bobber")
	Global.fish_already_interested = false
	if SignalBus.reel_complete.is_connected(is_reel_complete):
		pass
	else:
		SignalBus.reel_complete.connect(is_reel_complete)


func _physics_update(_delta: float) -> void:
	fish.global_position = bobber.global_position
	

func is_reel_complete(value):
	if value == true:
		fish.queue_free()
