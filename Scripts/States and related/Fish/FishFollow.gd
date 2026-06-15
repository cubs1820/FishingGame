extends FishState

class_name FishFollow

@onready var fish: CharacterBody2D = $"../.."

var nearby_fish : CharacterBody2D
var bobber : RigidBody2D
var move_speed : int


func enter():
	move_speed = fish.resource.speed
	print("MS: ", move_speed)
	print("Follow")

func _physics_update(_delta: float) -> void:
	if bobber:
		var direction = bobber.global_position - fish.global_position
		fish.velocity = (direction * move_speed) * 0.05



func _on_follow_zone_body_entered(body: Node2D) -> void:
	bobber = body


func _on_follow_zone_body_exited(body: Node2D) -> void:
	bobber = null
	fish_state_machine.change_state("FishIdle")
