extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var fish: CharacterBody2D = $"."
@export var resource : FishResource
var wander_timer : float
var speed : int
var data
var num : int = 0


func _ready() -> void:
	sprite_2d.set_texture(resource.sprite)

func _process(_delta: float) -> void:
	pass

func _physics_process(_delta: float) -> void:
	move_and_slide()

func send_fish_info(caught):
	if caught == true && num == 0:
		num += 1
		data = resource.send_fish_data(resource.size)
		FishSignals.fish_info.emit(data)
		num = 0
		#self.queue_free()

func other_fish_interested(value : bool): # Set up system that only allows one fish to be interested in the lure at a time
	pass # First catch still doesnt automatically reel in
