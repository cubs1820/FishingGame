extends CanvasLayer

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var in_game_menu: CanvasLayer = $"."


func _ready() -> void:
	animation_player.play("fade in")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fade in":
		Global.menu_open = true
	if anim_name == "fade out":
		in_game_menu.hide()
		Global.menu_open = false


func _on_quit_pressed() -> void:
	$"Quit Window".show()

func _on_save_pressed() -> void:
	#var map_res = TestSaveload.map.duplicate()
	TestSaveload.save_game()
#	TestSaveload.map.save_game(0, 0, 0, 255, Vector2(0, 0), TestSaveload.map.shops, TestSaveload.map.translated_shop_pos)


func _on_desktop_pressed() -> void:
	get_tree().quit()


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/UI/main_menu.tscn")
