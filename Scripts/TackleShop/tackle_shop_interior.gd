extends Control

@export var bait : PackedScene
@export var lure2 : PackedScene
@export var lure_container : HBoxContainer
@export var bait_container : HBoxContainer



func _ready() -> void:
	for i in range(3):
		var lure_instance = lure2.instantiate()
		lure_container.add_child(lure_instance)
		var bait_instance = bait.instantiate()
		bait_container.add_child(bait_instance)
