extends Control

@export var lure : PackedScene
@export var Hbox_container : HBoxContainer

func _ready() -> void:
	for i in range(2):
		var lure_instance = lure.instantiate()
		Hbox_container.add_child(lure_instance)
