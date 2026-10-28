extends Control

@onready var v_box: VBoxContainer = $ScrollContainer/VBoxContainer
@onready var map_save_panel = preload("res://Scenes/UI/map_save_panel.tscn")
@onready var map_preview: TextureRect = $"Map Preview Outline/MarginContainer/TextureRect"
@onready var save_select: Control = $"."
@onready var loading = preload("uid://cyfhhsn2vphh")
var slot
var button
var loaded_data
var file_name : String

func _ready() -> void:
	MapGenG.map_save_pressed.connect(on_button_pressed)
	TestSaveload.map_files_contents()
	for i in TestSaveload.map_files_in_directory.size():
		slot = map_save_panel.instantiate()
		v_box.add_child(slot)
		button = slot.get_child(0)
		file_name = TestSaveload.map_files_in_directory[i]
		button.text = file_name


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if map_preview.texture:
		$Play.disabled = false

func on_button_pressed(butt) -> void:
	var button = butt.get_child(0)
	loaded_data = TestSaveload.load_map(TestSaveload.MAP_PATH + "/" + file_name)
	map_preview.texture = loaded_data.map_texture
	for i in v_box.get_children():
		for b in i.get_children():
			if b != butt:
				b.button_pressed = false

func _on_yes_pressed() -> void:
	#TestSaveload.new_game(TestSaveload.MAP_PATH + "/" + file_name)
	TestSaveload.new_game()
	$ScrollContainer.hide()
	$"Start New Game".hide()
	SceneLoader.load_scene_path("res://Scenes/main.tscn")

func _on_no_pressed() -> void:
	$"Start New Game".hide()

func _on_play_pressed() -> void:
	if map_preview.texture && loaded_data.new_game == true:
		#print(loaded_data.new_game)
		$"Start New Game".show()
	else:# if map_preview.texture && !TestSaveload.map.new_game:
		#print(loaded_data.new_game)
		$"Continue Game".show()


func _on_yes_continue_pressed() -> void:
	TestSaveload.continue_game(loaded_data)
	$ScrollContainer.hide()
	$"Continue Game".hide()
	SceneLoader.load_scene_path("res://Scenes/main.tscn")


func _on_no_continue_pressed() -> void:
	$"Continue Game".hide()
