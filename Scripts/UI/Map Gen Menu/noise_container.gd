extends HBoxContainer

@onready var container: HBoxContainer = $"."
@onready var perlin: Button = $Perlin
@onready var simplex: Button = $Simplex
@onready var simplex_smooth: Button = $"Simplex Smooth"
@onready var cellular: Button = $Cellular
@onready var value: Button = $Value
@onready var value_cubic: Button = $"Value Cubic"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	perlin.button_pressed = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass



func _on_perlin_pressed() -> void:
	simplex.button_pressed = false
	simplex_smooth.button_pressed = false
	cellular.button_pressed = false
	value.button_pressed = false
	value_cubic.button_pressed = false

func _on_simplex_pressed() -> void:
	perlin.button_pressed = false
	simplex_smooth.button_pressed = false
	cellular.button_pressed = false
	value.button_pressed = false
	value_cubic.button_pressed = false

func _on_simplex_smooth_pressed() -> void:
	perlin.button_pressed = false
	simplex.button_pressed = false
	cellular.button_pressed = false
	value.button_pressed = false
	value_cubic.button_pressed = false

func _on_cellular_pressed() -> void:
	perlin.button_pressed = false
	simplex.button_pressed = false
	simplex_smooth.button_pressed = false
	value.button_pressed = false
	value_cubic.button_pressed = false

func _on_value_pressed() -> void:
	perlin.button_pressed = false
	simplex.button_pressed = false
	simplex_smooth.button_pressed = false
	cellular.button_pressed = false
	value_cubic.button_pressed = false

func _on_value_cubic_pressed() -> void:
	perlin.button_pressed = false
	simplex.button_pressed = false
	simplex_smooth.button_pressed = false
	value.button_pressed = false
	cellular.button_pressed = false
