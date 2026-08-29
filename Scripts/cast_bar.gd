extends TextureProgressBar

@onready var cast_bar: TextureProgressBar = $"."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.casting.connect(cast_anim)
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	#cast_bar.value += cast_bar.step
	pass

func cast_anim(check_casting : bool):
	if check_casting == false:
		cast_bar.texture_progress.set_current_frame(0)


func _on_value_changed(power: float) -> void:
	SignalBus.cast_power.emit(power)
