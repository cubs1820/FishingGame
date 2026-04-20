extends State

class_name CastState


var is_casting : bool = false
var cast_pow : float
@onready var cast_bar: TextureProgressBar = $"../../../Camera2D/CastBar"
var mouse_pos : Vector2
@onready var player: CharacterBody2D = $"../.."


func _ready() -> void:
	SignalBus.cast_power.connect(set_cast_power)
	mouse_pos = get_viewport().get_mouse_position()
	
	


func enter() -> void:
	is_casting = true
	
	var cast_dir := player.global_position.direction_to(mouse_pos)
	SignalBus.pole_dir.emit(cast_dir)
	#print(cast_dir)
	print("Cast State")

func _process(_delta: float) -> void:
	var character = state_machine.get_parent()
	character.velocity = character.velocity * Global.GRAVITY
	
	if is_casting == true:
		SignalBus.casting.emit(is_casting)
		cast_bar.show()
		cast_bar.value += cast_bar.step
	else:
		cast_bar.hide()
		cast_bar.value = 0
		cast_bar.texture_progress.set_current_frame(0)

func handle_input(_event : InputEvent) -> void:
	#if Input.is_action_pressed("Cast"):
		#SignalBus.casting.emit(is_casting)
		#
	if Input.is_action_just_released("Cast"):
		is_casting = false
		SignalBus.casting.emit(is_casting)
		state_machine.change_state("lineinair")
	pass



func set_cast_power(power) -> void:
	cast_pow = power
	
