extends Area2D

@onready var sushi_shop: Node2D = $".."

var player : CharacterBody2D
var bobber : CharacterBody2D

var player_near_shop : bool = false
var bobber_near_shop : bool = false 
# To have the player be able to cast towards the shop and access it instead
# instead of having to be close to it themselves

func _process(delta: float) -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	if body == player:
		player_near_shop = true
		SignalBus.player_near_sushi.emit(player_near_shop)
	elif body == bobber:
		bobber_near_shop = true
		SignalBus.bobber_near_sushi.emit(bobber_near_shop)


func _on_body_exited(body: Node2D) -> void:
	if body == player:
		player_near_shop = false
		SignalBus.player_near_sushi.emit(player_near_shop)
	elif body == bobber:
		bobber_near_shop = false
		SignalBus.bobber_near_sushi.emit(bobber_near_shop)
