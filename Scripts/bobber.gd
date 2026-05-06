extends RigidBody2D

var bobber_exists : bool = false

func _on_tree_entered() -> void:
	bobber_exists = true
	SignalBus.bobber_ready.emit(bobber_exists)



func _on_tree_exited() -> void:
	bobber_exists = false
	SignalBus.bobber_ready.emit(bobber_exists)
