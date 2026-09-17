extends Control

@export var lure1 : PackedScene
@export var lure2 : PackedScene
@export var Hbox_container : HBoxContainer


func _ready() -> void:
	for i in range(2):
		if i == 1:
			var lure_instance = lure1.instantiate()
			Hbox_container.add_child(lure_instance)
		else:
			var lure_instance = lure2.instantiate()
			Hbox_container.add_child(lure_instance)
