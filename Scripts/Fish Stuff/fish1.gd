extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var fish: CharacterBody2D = $"."
@export var resource : FishResource
var wander_timer : float
var speed : int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite_2d.set_texture(resource.sprite)
	 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#if fish.global_position
	pass

func _physics_process(delta: float) -> void:
	move_and_slide()
