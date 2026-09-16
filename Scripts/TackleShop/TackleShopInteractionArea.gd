extends Area2D


@onready var tackle_shop: Node2D = $".."
var timer : float = 3
var ready_to_emit_signal : bool = false
var player_near_shop : bool = false
@export var scene = preload("res://Scenes/TackleShop/TackleShopInterior.tscn")

func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer -= delta
	if timer <= 0:
		ready_to_emit_signal = true
	
	if Input.is_action_just_pressed("Interact") && player_near_shop == true:
		scene.instantiate()
		tackle_shop.add_child(scene)
# instantiate scene from main script or some shit

func _on_body_entered(_body: Node2D) -> void:
	player_near_shop = true
	if ready_to_emit_signal == true:
		SignalBus.player_entered_shop_zone.emit(true)

func _on_body_exited(_body: Node2D) -> void:
	player_near_shop = false
	if ready_to_emit_signal == true:
		SignalBus.player_entered_shop_zone.emit(false)
