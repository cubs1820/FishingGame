extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var fish: CharacterBody2D = $"."
@export var resource : FishResource
var wander_timer : float
var speed : int
var data
var num : int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite_2d.set_texture(resource.sprite)
	#FishSignals.fish_caught.connect(send_fish_info)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	move_and_slide()

func send_fish_info(caught):
	
	if caught == true && num == 0:
		num += 1
		data = resource.send_fish_data(resource.size)
		FishSignals.fish_info.emit(data)
		num = 0
		#self.queue_free()
