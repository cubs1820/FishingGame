extends HBoxContainer

@onready var none: Button = $None
@onready var fbm: Button = $FBM
@onready var ridged: Button = $Ridged
@onready var ping_pong: Button = $"Ping-Pong"

func _ready() -> void:
	ping_pong.button_pressed = true
	MapGenG.fractal_type.emit("ping-pong")

func _process(_delta: float) -> void:
	pass

func _on_none_pressed() -> void:
	MapGenG.fractal_type.emit("none")
	fbm.button_pressed = false
	ridged.button_pressed = false
	ping_pong.button_pressed = false


func _on_fbm_pressed() -> void:
	MapGenG.fractal_type.emit("fbm")
	none.button_pressed = false
	ridged.button_pressed = false
	ping_pong.button_pressed = false


func _on_ridged_pressed() -> void:
	MapGenG.fractal_type.emit("ridged")
	fbm.button_pressed = false
	none.button_pressed = false
	ping_pong.button_pressed = false


func _on_ping_pong_pressed() -> void:
	MapGenG.fractal_type.emit("ping-pong")
	fbm.button_pressed = false
	ridged.button_pressed = false
	none.button_pressed = false
