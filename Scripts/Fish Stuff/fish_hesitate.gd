extends FishState

class_name FishHesitate



func enter() -> void:
	pass


func _process(delta: float) -> void:
	pass





func _on_follow_zone_body_exited(body: Node2D) -> void:
	fish_state_machine.change_state("FishIdle")
