extends Control

@export var bait : PackedScene
@export var lure2 : PackedScene
@export var lure_container : HBoxContainer
@export var bait_container : HBoxContainer
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"



func _ready() -> void:
	animation_player.play("TransIn")
	for i in range(3):
		var lure_instance = lure2.instantiate()
		lure_container.add_child(lure_instance)
		var bait_instance = bait.instantiate()
		bait_container.add_child(bait_instance)


func _on_animation_player_animation_started(anim_name: StringName) -> void:
	if anim_name == "TransIn":
		Global.shopping = true
