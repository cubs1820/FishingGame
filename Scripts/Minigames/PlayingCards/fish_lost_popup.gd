extends Control

@onready var fish_lost_popup: Control = $"."

# add signal that has the player reel in after losing to the fish 
func _ready() -> void:
	#fish_lost_popup.show()
	$AnimationPlayer.play("Outline intro")
	#if $AnimationPlayer.is_animation_active():
		#$TextureRect.show()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "Fade in":
		SignalBus.emit_signal("ready_to_free_cardgame")
	if anim_name == "Outline intro":
		$AnimationPlayer.play("Fade in")
		$TextureRect/You.show()
		$TextureRect/Lost.show()
		$TextureRect/to.show()
		$TextureRect/a.show()
		$TextureRect/fish.show()


#func _on_animation_player_animation_started(anim_name: StringName) -> void:
	#if anim_name == "Outline intro":
		#
