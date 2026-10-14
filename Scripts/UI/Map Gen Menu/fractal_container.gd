extends HBoxContainer

@onready var none: Button = $None
@onready var fbm: Button = $FBM
@onready var ridged: Button = $Ridged
@onready var ping_pong: Button = $"Ping-Pong"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ping_pong.button_pressed = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_none_pressed() -> void:
	fbm.button_pressed = false
	ridged.button_pressed = false
	ping_pong.button_pressed = false


func _on_fbm_pressed() -> void:
	none.button_pressed = false
	ridged.button_pressed = false
	ping_pong.button_pressed = false


func _on_ridged_pressed() -> void:
	fbm.button_pressed = false
	none.button_pressed = false
	ping_pong.button_pressed = false


func _on_ping_pong_pressed() -> void:
	fbm.button_pressed = false
	ridged.button_pressed = false
	none.button_pressed = false
