extends HSlider

@onready var value_label: Label = $"Value Label"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	value_label.text = str(value)
	MapGenG.m_water_level = value

func _on_value_changed(val: float) -> void:
	value_label.text = str(val)
	MapGenG.m_water_level = value
