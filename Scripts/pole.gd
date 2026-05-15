extends CharacterBody2D

@onready var player: CharacterBody2D = $".."

var og_bobber_pos : Vector2
@onready var rod_tip: Marker2D = $"Rod Tip"
var tip_pos : Vector2

@onready var pole_sprite: Sprite2D = $PoleSprite

@onready var pole: CharacterBody2D = $"."
var rangex : float
var rangey : float

var is_casting : bool = false
var mouse_pos : Vector2
var last_mouse_pos : Vector2
var cur_state : State

func _ready() -> void:
	SignalBus.casting.connect(pole_flick)
	SignalBus.pole_dir.connect(casting_pole_dir)
	SignalBus.current_state.connect(pole_freeze)
	

func pole_flick(check_casting) -> void:
	is_casting = check_casting
	if check_casting != true:
		pole_sprite.set_rotation_degrees(0)
	if check_casting == true:
		mouse_pos = get_global_mouse_position()
		look_at(mouse_pos)
		pole_sprite.set_rotation_degrees(-45)


func casting_pole_dir(dir : Vector2):
	last_mouse_pos = dir

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	SignalBus.rod_tip_pos.emit(rod_tip.position)
	tip_pos = rod_tip.global_position
	
	#if mouse_pos.x < player.position.x:
		#pole_sprite.flip_v = true
		##pole_sprite.offset.x = 13
		#
	#
	#else:
		#pole_sprite.flip_v = false
		##pole_sprite.offset.x = 7
		##pole_sprite.offset.y = 3
		
	
	pole_freeze()

func get_state(state) -> void:
	cur_state = state

func pole_freeze() -> void:
	
	match cur_state:
		CastState, LineInAir, ReelState, LineOutState:
			pole.set_lock_rotation_enabled(true)
		_:
			pass
