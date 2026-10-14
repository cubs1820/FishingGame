extends HBoxContainer

@onready var square_bump: Button = $"Square Bump"
@onready var euclidian_squared: Button = $"Euclidian Squared"
@onready var super_ellipse_falloff: Button = $"Super Ellipse Falloff"
@onready var hyperbolic_falloff: Button = $"Hyperbolic Falloff"
@onready var circle_mask: Button = $"Circle Mask"

func _ready() -> void:
	euclidian_squared.button_pressed = true
	MapGenG.arch_function.emit("euclid")

func _process(_delta: float) -> void:
	pass

func _on_square_bump_pressed() -> void:
	MapGenG.arch_function.emit("square")
	euclidian_squared.button_pressed = false
	super_ellipse_falloff.button_pressed = false
	hyperbolic_falloff.button_pressed = false
	circle_mask.button_pressed = false

func _on_euclidian_squared_pressed() -> void:
	MapGenG.arch_function.emit("euclid")
	square_bump.button_pressed = false
	super_ellipse_falloff.button_pressed = false
	hyperbolic_falloff.button_pressed = false
	circle_mask.button_pressed = false

func _on_super_ellipse_falloff_pressed() -> void:
	MapGenG.arch_function.emit("super")
	euclidian_squared.button_pressed = false
	square_bump.button_pressed = false
	hyperbolic_falloff.button_pressed = false
	circle_mask.button_pressed = false

func _on_hyperbolic_falloff_pressed() -> void:
	MapGenG.arch_function.emit("hyper")
	euclidian_squared.button_pressed = false
	super_ellipse_falloff.button_pressed = false
	square_bump.button_pressed = false
	circle_mask.button_pressed = false


func _on_circle_mask_pressed() -> void:
	MapGenG.arch_function.emit("circle")
	euclidian_squared.button_pressed = false
	super_ellipse_falloff.button_pressed = false
	square_bump.button_pressed = false
	hyperbolic_falloff.button_pressed = false
