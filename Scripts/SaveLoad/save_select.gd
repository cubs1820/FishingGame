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
		button.text = TestSaveload.map_files_in_directory[i]
	v_box.add_spacer(true) # Adds empty control to the top of the vbox so none of the important nodes get cut off
	v_box.add_spacer(false)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if map_preview.texture:
		$Play.disabled = false

func on_button_pressed(butt) -> void:
	var buttontext = butt.get_child(0)
	loaded_data = TestSaveload.load_map(TestSaveload.MAP_PATH + "/" + buttontext.text)
	#print("Path: ", TestSaveload.MAP_PATH + "/" + button.text)
	#print("Loaded data variable: ", loaded_data)
	map_preview.texture = loaded_data.map_texture
	for i in v_box.get_children():
		for b in i.get_children():
			if b != butt:
				b.button_pressed = false

func _on_yes_pressed() -> void:
	TestSaveload.new_game()
	$ScrollContainer.hide()
	$"Start New Game".hide()
	SceneLoader.load_scene_path("res://Scenes/main.tscn")

func _on_no_pressed() -> void:
	$"Start New Game".hide()

func _on_play_pressed() -> void:
	if map_preview.texture && loaded_data.new_game == true:
		$"Start New Game".show()
	else:
		$"Continue Game".show()


func _on_yes_continue_pressed() -> void:
	#print("Loaded data variable on continue: ", loaded_data)
	TestSaveload.continue_game(loaded_data)
	$ScrollContainer.hide()
	$"Continue Game".hide()
	SceneLoader.load_scene_path("res://Scenes/main.tscn")


func _on_no_continue_pressed() -> void:
	$"Continue Game".hide()
