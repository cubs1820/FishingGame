extends State

class_name LineInAir

var character
var bobber
var rod_tip
var pinjoint
var main_Scene
var line
var pole

var pole_dir : Vector2

var starting_pos : Vector2
var final_pos : Vector2

var velo : float
var veloc : Vector2
var line_velo : Vector2 = Vector2.ZERO

#var vertical_velocity := 0.0
var peak_height : float = 0.0
var gravity := 0.94
var height := 0.0

var min_flight : float = 0.6
var max_flight : float = 1.2

var min_distance : float = 50
var max_distance : float = 300



var elapsed_time := 0.0
var total_flight_time := 0.0
var has_landed := false


func _ready() -> void:
	SignalBus.cast_power.connect(set_cast_power)
	SignalBus.pole_dir.connect(get_pole_dir)
	

func enter() -> void:
	#print("Line in air")
	#Global.bobber_followable = false
	
	#var bobber_followable : bool = false
	#SignalBus.can_follow_bobber.emit(bobber_followable)
	
	character = state_machine.get_parent()
	pole = character.get_child(2)
	#line = character.get_node("Pole/FishLine")
	if line == null:
		if character.find_child("FishLine", true, false) != null:
			line = character.find_child("FishLine", true, false)
	rod_tip = character.get_node("Pole/Rod Tip")
	if character.find_child("Bobber", true, false) != null:
		bobber = character.find_child("Bobber", true, false) # = character.find_child("Bobber", true, false)
	
	starting_pos = rod_tip.global_position
	final_pos = character.get_global_mouse_position()
	#pinjoint = character.get_node("Pole/FishLine/PinJoint2D")
	if character.find_child("PinJoint2D", true, false) != null:
		pinjoint = character.find_child("PinJoint2D", true, false)
	main_Scene = character.get_parent()
	character.velocity = character.velocity * Global.casting_grav
	
	# Spawn bobber / When adding trolling, add bobber as child of character so that the bobber follows the player
	#var new_bob = Global.bobber_scene.instantiate()
	#character.add_child(new_bob)
	#get_tree().current_scene.add_child(new_bob)
	#bob = new_bob
	#get_tree().current_scene.add_sibling(fish_line)
	
	if bobber != null:
		bobber.global_position = starting_pos
	
	launch(starting_pos, final_pos, velo)




func update(delta: float) -> void:
	if has_landed:
		return
	elapsed_time += delta
	if character.find_child("Bobber", true, false) == null:
		bobber = character.find_child("Bobber", true, false)
	#else:
		#print("Bobber is null")
	bobber.apply_central_impulse(veloc * delta)
	var bobgp = bobber.global_position
	SignalBus.bobber_position.emit(bobgp)
	var t = elapsed_time / total_flight_time
	
	# Parabolic arc 
	height = 4.0 * peak_height * t * (1.0 - t)
	
	#bobber.get_node("Sprite2D").position.y = -height
	#bobber.position.y = -height
	
	if elapsed_time >= total_flight_time:
		land()
	




func launch(start_position: Vector2, target_position: Vector2, charge: float) -> void:
	var cast_power = clamp(charge / 200.0, 0.0, 1.0)
	#print(cast_power)
	var _cast_vec : Vector2 = Vector2(charge, charge)
	var half_cast_vec : Vector2 = Vector2(charge * 0.5, charge * 0.5)
	var to_mouse = target_position - start_position
	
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
	peak_height = lerp(10, 75, cast_power)
	
	final_pos = start_position + to_mouse
	
	veloc = (final_pos - start_position) / flight_time
	
	if pinjoint:
		pinjoint.queue_free()
	if bobber:
		bobber.apply_central_impulse(veloc)
	total_flight_time = flight_time
	elapsed_time = 0.0
	has_landed = false



func land() -> void:
	has_landed = true
	var bobber_land_pos = bobber.global_position
	bobber.global_position = final_pos
	#bobber.get_node("Sprite2D").position.y = 0
	line.reparent($"../../..")
	if main_Scene.get_child(3):
		var line_node = main_Scene.get_child(3)
		#var nline = line_node.get_child(0)
		#var new_line = FishLine.new()
		#new_line.set_rope_length(20)
		#new_line.pos[0] = rod_tip.global_position
		#nline.hide()
		pole.set_disable_mode(4)
	else:
		print("Line reparenting failed")
	veloc = Vector2.ZERO
	SignalBus.bobber_landed.emit(has_landed)
	SignalBus.bobber_land_position.emit(bobber_land_pos)
	print("Landed")

func set_cast_power(power) -> void:
	velo = power

func get_pole_dir(dir) -> void:
	pole_dir = dir

func handle_input(_event : InputEvent):
	if Input.is_action_pressed("Reel"):
		
		state_machine.change_state("reelstate")
