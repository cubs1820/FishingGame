extends State

class_name CastState


var is_casting : bool = false
var cast_pow : float
@onready var cast_bar: TextureProgressBar = $"../../../Camera2D/CastBar"
var mouse_pos : Vector2
@onready var player: CharacterBody2D = $"../.."

var pole
var pole_sprite
var rope_array : Array[Node] = []
var bobber


func _ready() -> void:
	mouse_pos = get_viewport().get_mouse_position()


func enter() -> void:
	is_casting = true
	Global.bobber_followable = true
	var cast_dir := player.global_position.direction_to(mouse_pos)
	SignalBus.pole_dir.emit(cast_dir)
	
	rope_array = get_tree().get_nodes_in_group("PhysicsRope")
	for i in rope_array.size():
		#if rope_array[i].get_process_mode() != Node.PROCESS_MODE_DISABLED:
			#rope_array[i].set_process_mode(Node.PROCESS_MODE_DISABLED)
		#if rope_array[i].is_freeze_enabled() != true:
			#rope_array[i].set_freeze_enabled(true)
		rope_array[i].queue_free()
	
	bobber = get_tree().get_first_node_in_group("Bobber")
	#bobber.gravity_scale = 0.0
	
	pole = get_tree().get_first_node_in_group("Pole")
	pole_sprite = pole.get_child(0)
	
	
	var tween = get_tree().create_tween()
	tween.tween_property(pole_sprite, "rotation_degrees", -90, 0.5)
	tween.set_ease(Tween.EASE_OUT)
	

func _physics_process(_delta: float) -> void:
	var character = state_machine.get_parent()
	character.velocity = character.velocity * Global.casting_grav

func _process(_delta: float) -> void:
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
		Global.bobber_followable = true
		var tween2 = get_tree().create_tween()
		tween2.tween_property(pole_sprite, "rotation_degrees", 90, 0.1)
		var tween3 = get_tree().create_tween()
		tween3.tween_property(pole_sprite, "rotation_degrees", -20, 1).set_delay(1)
		#tween3.set_ease(Tween.EASE_IN)
		state_machine.change_state("lineinair")
	pass
