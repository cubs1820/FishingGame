extends FishState

class_name FishFollow

@onready var fish: CharacterBody2D = $"../.."

var bobber : RigidBody2D
var move_speed : int
var direction
var pos : Vector2 = Vector2(5, 5)
var bobber_being_followed : bool = false

func enter():
	bobber_being_followed = true
	Global.fish_already_interested = true
	move_speed = fish.resource.speed
	#print("MS: ", move_speed)
	#print("Follow")

func _physics_update(_delta: float) -> void:
	if bobber:
		direction = bobber.global_position - fish.global_position
		fish.velocity = (direction * move_speed) * 0.05

func update(_delta: float):
	if direction:
		if abs(direction.x) < pos.x:
			fish_state_machine.change_state("FishHooked")

func _on_follow_zone_body_entered(body: Node2D) -> void:
	bobber = body


func _on_follow_zone_body_exited(_body: Node2D) -> void:
	bobber = null
	Global.fish_already_interested = false
	fish_state_machine.change_state("FishIdle")
