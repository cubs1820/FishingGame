extends TextureProgressBar

@onready var cast_bar: TextureProgressBar = $"."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.casting.connect(cast_anim)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func cast_anim(check_casting : bool):
	if check_casting == false:
		cast_bar.texture_progress.set_current_frame(0)
