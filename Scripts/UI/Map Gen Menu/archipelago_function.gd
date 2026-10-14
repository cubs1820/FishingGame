extends HBoxContainer

@onready var square_bump: Button = $"Square Bump"
@onready var euclidian_squared: Button = $"Euclidian Squared"
@onready var super_ellipse_falloff: Button = $"Super Ellipse Falloff"
@onready var hyperbolic_falloff: Button = $"Hyperbolic Falloff"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	euclidian_squared.button_pressed = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_square_bump_pressed() -> void:
	euclidian_squared.button_pressed = false
	super_ellipse_falloff.button_pressed = false
	hyperbolic_falloff.button_pressed = false


func _on_euclidian_squared_pressed() -> void:
	square_bump.button_pressed = false
	super_ellipse_falloff.button_pressed = false
	hyperbolic_falloff.button_pressed = false


func _on_super_ellipse_falloff_pressed() -> void:
	euclidian_squared.button_pressed = false
	square_bump.button_pressed = false
	hyperbolic_falloff.button_pressed = false

func _on_hyperbolic_falloff_pressed() -> void:
	euclidian_squared.button_pressed = false
	super_ellipse_falloff.button_pressed = false
	square_bump.button_pressed = false
