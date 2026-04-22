extends State

class_name LineInAirOG

# Use projectile formula to calculate the time in air to know when to change state
var character
var bob
var bob_init_pos
var bob_init_pos2
var mouse_pos : Vector2

var pole_dir : Vector2

var starting_pos : Vector2
var final_pos : Vector2
var velo : float
var veloc : Vector2
var vertical_velocity = 0.0
var gravity = 0.0
var height = 0.0
var cast_direction : int 

var min_flight : float = 0.6
var max_flight : float = 1.2
var flightT : float = max_flight

var min_distance : float = 50
var max_distance : float = 300

func _ready() -> void:
	SignalBus.cast_power.connect(set_cast_power)
	SignalBus.pole_dir.connect(get_pole_dir)

func enter() -> void:
	print("Line in air")
	
	
	final_pos = get_viewport().get_mouse_position()
	
	character = state_machine.get_parent()
	character.velocity = character.velocity * Global.GRAVITY
	
	character.add_child(Global.bobber_scene.instantiate())
	bob = character.get_child(4)
	bob_init_pos = character.get_child(2).get_child(0) # Right Pole Marker2d 
	bob_init_pos2 = character.get_child(2).get_child(1) # Left Pole Marker2d
	
	starting_pos = bob_init_pos.position
	
	launch(starting_pos, final_pos, velo)
	
	#if mouse_pos.x > 0:
		#bob.global_position = bob_init_pos.global_position
	#if mouse_pos.x < 0:
		#bob.global_position = bob_init_pos2.global_position
	

func update(delta: float) -> void:
	bob.position += veloc * delta
	
	vertical_velocity += gravity * delta
	height += vertical_velocity * delta
	
	bob.position.y = height
	
	
	flightT -= delta
	
	if flightT <= min_flight:
		veloc = Vector2.ZERO
		
		print("Landed")


func launch(start_position, target_position, charge):
	var cast_power = charge / 120.0
	
	var distance = lerp(min_distance, max_distance, cast_power)
	var flight_time = lerp(min_flight, max_flight, cast_power)
	var max_height = lerp(50, 200, cast_power)
	
	var direction = (target_position - start_position).normalized()
	veloc = direction * (distance / flight_time)
	
	vertical_velocity = (2 * max_height) / flight_time * -1
	gravity = 3 * max_height / (flight_time * flight_time)


func set_cast_power(power) -> void:
	velo = power

func get_pole_dir(dir) -> void:
	pole_dir = dir

func handle_input(_event : InputEvent):
	if Input.is_action_pressed("Reel"):
		state_machine.change_state("reelstate")
