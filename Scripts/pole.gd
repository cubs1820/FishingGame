extends AnimatedSprite2D

@onready var player: CharacterBody2D = $".."

var og_bobber_pos : Vector2
@onready var rod_tip: Marker2D = $"Rod Tip"
@onready var rod_tip2: Marker2D = $"Rod Tip2"

var rt2 : Vector2
@onready var pole: AnimatedSprite2D = $"."
var rangex : float
var rangey : float

var is_casting : bool = false
var mouse_pos : Vector2
var last_mouse_pos : Vector2
var cur_state : String

func _ready() -> void:
	SignalBus.casting.connect(pole_flick)
	SignalBus.pole_dir.connect(casting_pole_dir)
	
	
	rt2 = rod_tip2.position

func pole_flick(check_casting) -> void:
	is_casting = check_casting
	if check_casting != true:
		pole.set_frame(0)
	if check_casting == true:
		pole.set_frame(1)
		


func casting_pole_dir(dir : Vector2):
	last_mouse_pos = dir

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	mouse_pos = get_global_mouse_position()
	
	if mouse_pos.x < player.position.x:
		pole.flip_v = true
		pole.offset.x = -7
		
	
	else:
		pole.flip_v = false
		pole.offset.x = -10
		
	

	if is_casting == true:
		look_at(last_mouse_pos)
		#print("looking at last_mouse_pos")
	else:
		look_at(mouse_pos)
		#print("looking at mouse_pos")



#func pole_freeze() -> void:
	#if is_casting == true:
		#look_at(last_mouse_pos)
	#else:
		#look_at(mouse_pos)
