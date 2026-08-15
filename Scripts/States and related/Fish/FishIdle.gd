extends FishState

class_name FishIdle


@onready var fish: CharacterBody2D = $"../.."

var bobber : RigidBody2D
var fish_node
var main
var move_direction : Vector2
var wander_time : float
var bob_followable : bool

func random_wander():
	move_direction = Vector2(randf_range(1, -1), randf_range(1, -1)).normalized()
	wander_time = randf_range(1, 5)



func enter():
	#fish_node = fish_state_machine.get_parent()
	#main = fish_node.get_parent()
	#if main.find_child("Bobber", true, false) != null:
		#bobber = main.find_child("Bobber", true, false)
	##bobber = get_tree().get_first_node_in_group("Bobber")
	
	#if not SignalBus.can_follow_bobber.is_connected(bob_follow):
		#SignalBus.can_follow_bobber.connect(bob_follow)
	
	random_wander()
	#print("FishIdle")

func update(delta : float):
	if wander_time > 0:
			wander_time -= delta
	else:
		random_wander()
	
	


func _physics_update(_delta : float):
	if fish:
		fish.velocity = move_direction * fish.resource.speed
	
	#var direction = bobber.global_position - fish_node.global_position

#func bob_follow(followable : bool):
	#bob_followable = followable

func _on_follow_zone_body_entered(body: Node2D) -> void:
	if body is RigidBody2D && Global.bobber_followable == true:
		
		fish_state_machine.change_state("FishFollow")
		
