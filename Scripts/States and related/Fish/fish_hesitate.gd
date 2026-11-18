extends FishState

class_name FishHesitate

@onready var fish: CharacterBody2D = $"../.."
@onready var exclamation: Sprite2D = $"../../Exclamation"
var exclamation_timer : float = 0.0
var bobber : RigidBody2D
var move_speed : int

func enter() -> void:
	exclamation_timer = 0.0
	exclamation.show()
	
	if Global.fish_already_interested == true:
		fish_state_machine.change_state("FishIdle")
		print("Other fish already following, changing to idle")

func _physics_update(_delta : float):
	if fish:
		fish.velocity = Vector2.ZERO

func update(delta: float) -> void:
	#print(exclamation_timer)
	if bobber:
		exclamation_timer += delta
	if Global.fish_already_interested == true:
		fish_state_machine.change_state("FishIdle")
		print("Other fish already following, changing to idle")
	
	if exclamation_timer > 1:
		exclamation.hide()
		fish_state_machine.change_state("FishFollow")


func _on_follow_zone_body_exited(_body: Node2D) -> void:
	exclamation.hide()
	fish_state_machine.change_state("FishIdle")


func _on_follow_zone_body_entered(body: Node2D) -> void:
	bobber = body
