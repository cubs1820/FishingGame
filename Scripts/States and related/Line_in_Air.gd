extends State

class_name LineInAir

var character
var bob
var bob_init_pos
var bob_init_pos2

var pole_dir : Vector2

var starting_pos : Vector2
var final_pos : Vector2

var velo : float
var veloc : Vector2

#var vertical_velocity := 0.0
var peak_height : float = 0.0
var gravity := 0.0
var height := 0.0

var min_flight : float = 0.6
var max_flight : float = 1.2

var min_distance : float = 50
var max_distance : float = 300

var rod_tip

var elapsed_time := 0.0
var total_flight_time := 0.0
var has_landed := false

func _ready() -> void:
	SignalBus.cast_power.connect(set_cast_power)
	SignalBus.pole_dir.connect(get_pole_dir)

func enter() -> void:
	
	print("Line in air")
	
	character = state_machine.get_parent()
	rod_tip = character.get_node("Pole/Rod Tip")
	
	starting_pos = rod_tip.global_position
	final_pos = character.get_global_mouse_position()
	
	character.velocity = character.velocity * Global.GRAVITY
	
	# Spawn bobber
	var new_bob = Global.bobber_scene.instantiate()
	#character.add_child(new_bob)
	get_tree().current_scene.add_child(new_bob)
	bob = new_bob
	
	# Get pole markers
	#bob_init_pos = character.get_child(2).get_child(0)
	bob_init_pos2 = character.get_child(2).get_child(1)
	
	
	bob.global_position = starting_pos
	
	launch(starting_pos, final_pos, velo)

func update(delta: float) -> void:
	if has_landed:
		return

	elapsed_time += delta

	# Move horizontally ONLY
	bob.global_position += veloc * delta

	# Normalized time (0 → 1)
	var t = elapsed_time / total_flight_time

	# Parabolic arc (stable, symmetric, no physics drift)
	var height = 4.0 * peak_height * t * (1.0 - t)

	bob.get_node("Sprite2D").position.y = -height

	if elapsed_time >= total_flight_time:
		land()

func launch(start_position: Vector2, target_position: Vector2, charge: float) -> void:
	var cast_power = clamp(charge / 200.0, 0.0, 1.0)
	print(cast_power)
	var cast_vec : Vector2 = Vector2(charge, charge)
	var half_cast_vec : Vector2 = Vector2(charge * 0.5, charge * 0.5)
	var to_mouse = target_position - start_position
	print(to_mouse)
	
	if to_mouse.x < 0 && to_mouse.y < 0: # Top Left (-,-)
		if cast_power <= 0.25:
			to_mouse = to_mouse + half_cast_vec
		else:
			to_mouse = to_mouse - half_cast_vec
	elif to_mouse.x > 0 && to_mouse.y < 0: # Top Right (+,-)
		if cast_power <= 0.25:
			to_mouse.x = to_mouse.x - half_cast_vec.x
			to_mouse.y = to_mouse.y + half_cast_vec.y
		else:
			to_mouse.x = to_mouse.x + half_cast_vec.x
			to_mouse.y = to_mouse.y - half_cast_vec.y
	elif to_mouse.x > 0 && to_mouse.y > 0: # Bot Right (+,+)
		if cast_power <= 0.25:
			to_mouse = to_mouse - half_cast_vec
		else:
			to_mouse = to_mouse + half_cast_vec
	elif to_mouse.x < 0 && to_mouse.y > 0: # Bot Left (-,+)
		if cast_power <= 0.25:
			to_mouse.x = to_mouse.x + half_cast_vec.x
			to_mouse.y = to_mouse.y - half_cast_vec.y
		else:
			to_mouse.x = to_mouse.x - half_cast_vec.x
			to_mouse.y = to_mouse.y + half_cast_vec.y
	
	if to_mouse.length() > max_distance:
		to_mouse = to_mouse.normalized() * max_distance
	
	var flight_time = lerp(min_flight, max_flight, cast_power)
	peak_height = lerp(25, 100, cast_power)
	
	final_pos = start_position + to_mouse
	
	veloc = (final_pos - start_position) / flight_time
	
	total_flight_time = flight_time
	elapsed_time = 0.0
	has_landed = false

func land() -> void:
	has_landed = true
	
	bob.global_position = final_pos
	bob.get_node("Sprite2D").position.y = 0
	
	veloc = Vector2.ZERO
	
	print("Landed")

func set_cast_power(power) -> void:
	velo = power

func get_pole_dir(dir) -> void:
	pole_dir = dir

func handle_input(_event : InputEvent):
	if Input.is_action_pressed("Reel"):
		state_machine.change_state("reelstate")
