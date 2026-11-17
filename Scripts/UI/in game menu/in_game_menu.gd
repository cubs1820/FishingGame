extends CanvasLayer

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var in_game_menu: CanvasLayer = $"."


func _ready() -> void:
	pass


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fade in":
		Global.menu_open = true
	if anim_name == "fade out":
		in_game_menu.hide()
		Global.menu_open = false


func _on_quit_pressed() -> void:
	$"Quit Window".show()

func _on_save_pressed() -> void:
	TestSaveload.save_game()


func _on_desktop_pressed() -> void:
	get_tree().quit()


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/UI/main_menu.tscn")


func _on_return_pressed() -> void:
	$"Quit Window".hide()
