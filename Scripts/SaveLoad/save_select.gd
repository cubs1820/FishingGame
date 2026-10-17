extends Control

@onready var v_box: VBoxContainer = $ScrollContainer/VBoxContainer
@onready var map_save_panel = preload("res://Scenes/UI/map_save_panel.tscn")

func _ready() -> void:
	TestSaveload.map_files_contents()
	for i in TestSaveload.map_files_in_directory.size():
		var slot = map_save_panel.instantiate()
		v_box.add_child(slot)
		var label = slot.get_child(1)
		label.text = TestSaveload.map_files_in_directory[i]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
