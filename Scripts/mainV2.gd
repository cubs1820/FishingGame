extends Node2D
class_name Main

@onready var player: CharacterBody2D = $Player
@onready var tile_map: TileMapLayer = $TileMapLayer
@onready var camera: Camera2D = $Camera2D
@onready var pole: CharacterBody2D = $Player/Pole
@onready var rod_tip: Node2D = $"Player/Pole/PoleSprite/Rod Tip"
@onready var state_machine: StateMachine = $Player/StateMachine
@onready var player_spawn_area: CollisionShape2D = $"Player Spawn Area/CollisionShape2D"
@onready var cast_bar: TextureProgressBar = $Camera2D/CastBar
@export var mapw : int = 1000
@export var maph : int = 1000
@export var shop_button : Control
var player_spawn : Vector2i

var map_overview : Sprite2D

# Map gen and spawn arrays
var water_spawns : Array = []
var near_sand : Array = []
var all_water : Array = []
var s_water : Array = []
var m_water : Array = []
var d_water : Array = []
var land : Array = []
var sand : Array = []

var shop

var mouse_pos : Vector2 = DisplayServer.mouse_get_position()
var cast_state : bool

var shop_interior_scene = preload("res://Scenes/TackleShop/testui.tscn")
var shop_id
var player_in_range_of_shop : bool = true
var inventory_scene = preload("res://Scenes/UI/inventory.tscn")
var zoomed_in : bool = true

#New map vars
@export var center_mix := 0.7
@export var edge_mix := 0.95
@export var island_radius := 0.6   # radius of the circular gradient (1.0 = middle of map edge)
@export var blend_start := 0.5     # inside this radius: 100% circular-gradient center
@export var blend_end := 0.85 
@export var d_water_level := 0.80
@export var m_water_level := 0.88
@export var sand_level := 0.93
@export var land_level : float = 0.95
var map_array 

var noise := FastNoiseLite.new()

var w_level : String

func _ready() -> void:
	Global.mapw = mapw
	Global.maph = maph
	shop_button.hide()
	map_array = generate_elevation()
	#generate_biomes(width, height)
	generate_biomes(mapw, maph)
	create_map()
	coord_search()
	get_spawn()
	SignalBus.main_ready.emit(player_spawn)
	SignalBus.player_entered_shop_zone.connect(show_shop_text)
	SignalBus.pass_shop_identity.connect(get_shop_id)

func _process(_delta):
	if Input.is_action_just_pressed("Interact") && player_in_range_of_shop == true && shop_id != null && Global.shopping == false:
		@warning_ignore("standalone_expression")
		var instantiate_shop = shop_interior_scene.instantiate()
		shop_id.add_child(instantiate_shop)
		Global.shopping = true
	elif Input.is_action_just_pressed("Interact"):
		pass
	if Input.is_action_just_pressed("Open Inventory") && Global.inventory_open == false:
		var instantiate_inventory = inventory_scene.instantiate()
		add_child(instantiate_inventory)
		Global.inventory_open = true
	if Input.is_action_just_pressed("Zoom"):
		set_zoom_level(2.3 if camera.zoom.x < 1.0 else 0.1)
	#if Input.is_action_just_pressed("Zoom") && camera.zoom == Vector2(0.1, 0.1):
		#camera.zoom = Vector2(2.3, 2.3)
	#elif Input.is_action_just_pressed("Zoom") && camera.zoom == Vector2(2.3, 2.3):
		#camera.zoom = Vector2(0.1, 0.1)

#func generate_elevation() -> Array:
	#noise.noise_type = FastNoiseLite.TYPE_PERLIN
	#noise.seed = randi()
	#noise.fractal_type = FastNoiseLite.FRACTAL_PING_PONG
	#noise.frequency = 0.01
	#
	#var map := []
	#for y in maph:
		#var row := []
		#for x in mapw:
			##var pos = Vector2(x, y)
			#var e := (noise.get_noise_2d(x, y) + 1.0)# * .5
			#
			#var nx := 2.0 * x / mapw - 1.0
			#var ny := 2.0 * y / maph - 1.0
			#if x > 200 && x < 800 && y > 200 && y < 800:
				#var d := euclidean_squared(nx, ny)
				#e = lerp(e, 1.0 - d, center_mix)
				#row.append(e)
			#else:
				#var d = hyperbolic_falloff(nx, ny, 0)
				#e = lerp(e, 1.0 - d, edge_mix)
				#row.append(e)
		#map.append(row)
	#return map

func generate_elevation() -> Array:
	noise.noise_type = FastNoiseLite.TYPE_PERLIN
	noise.seed = randi()
	noise.fractal_type = FastNoiseLite.FRACTAL_PING_PONG
	noise.frequency = 0.01

	var map := []
	for y in maph:
		var row := []
		for x in mapw:
			var base := noise.get_noise_2d(x, y) + 1.0
			var nx := 2.0 * x / mapw - 1.0
			var ny := 2.0 * y / maph - 1.0

			# Edge treatment: same as your original else-branch
			var e_edge := lerpf(base, 1.0 - hyperbolic_falloff(nx, ny, 0.0), edge_mix)
			# Center treatment: circular gradient
			var e_center := lerpf(base, 1.0 - euclidean_squared(nx, ny), center_mix)

			# Smooth hand-off by distance from the middle
			var r := sqrt(nx * nx + ny * ny)
			var w := 1.0 - smoothstep(blend_start, blend_end, r)
			row.append(lerpf(e_edge, e_center, w))
		map.append(row)
	return map

func generate_biomes(w, h):
	for x in w:
		for y in h:
			var pos = Vector2(x, y)
			var alt = map_array[x][y]
			if is_sand(alt) == true:
				tile_map.set_cell(pos, 1, Vector2(0,0), 0)
				sand.append(Vector2(x, y))
			elif is_land(alt) == true:
				tile_map.set_cell(pos, 3, Vector2(0,0), 0)
				land.append(Vector2(x, y))
			else:
				match water_depth(alt):
					"Deep":
						tile_map.set_cell(pos, 4, Vector2(0, 0), 0)
						d_water.append(Vector2(x, y))
						all_water.append(Vector2(x, y))
					"Medium":
						tile_map.set_cell(pos, 4, Vector2(0, 1), 0)
						m_water.append(Vector2(x, y))
						all_water.append(Vector2(x, y))
					"Shallow":
						tile_map.set_cell(pos, 4, Vector2(0, 2), 0)
						s_water.append(Vector2(x, y))
						all_water.append(Vector2(x, y))
	SignalBus.sand_tiles.emit(sand)

func create_map() -> void:
	var img = Image.create(mapw, maph, false, Image.FORMAT_RGB8)
	for y in maph:
		for x in mapw:
			var map_data = map_array[x][y]
			var color : Color
			if map_data >= land_level:
				color = Color8(34, 139, 34)
			elif map_data > sand_level:
				color = Color8(238, 214, 175)
			elif map_data >= m_water_level:
				color = Color8(100, 170, 230)    # shallow
			elif map_data >= d_water_level:
				color = Color8(65, 105, 225)     # medium
			else:
				color = Color8(25, 50, 140)      # deep
			img.set_pixel(x, y, color)
	
	map_overview = Sprite2D.new()
	map_overview.texture = ImageTexture.create_from_image(img)
	map_overview.centered = false
	map_overview.scale = Vector2(Global.tilesize, Global.tilesize)
	map_overview.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	map_overview.visible = false
	add_child(map_overview)

func get_spawn() -> void:
	var attempts : int = 0
	if all_water.size() == 0:
		coord_search()
	else:
		for x in range(near_sand.size()):
			if near_sand[x] not in land && near_sand[x] not in sand: 
				water_spawns.append(near_sand[x])
	if water_spawns.is_empty():
		print("water_spawns is null, trying again")
		coord_search()
		get_spawn()
	else:
		var possible_spawn = water_spawns.pick_random()
		#print(water_spawns)
		possible_spawn.x *= Global.tilesize
		possible_spawn.y *= Global.tilesize
		player_spawn = possible_spawn
		
	attempts += 1
	if attempts > 5:
		print("Max attempts reached")
		return

func position_in_r(position1: Vector2) -> bool:
	var rec : RectangleShape2D = player_spawn_area.shape
	var size : Vector2 = rec.size
	
	var t_left : Vector2 = player_spawn_area.global_position - (size / 2)
	var rect : Rect2 = Rect2(t_left, size)
	return rect.has_point(position1)

func coord_search() -> void:
	var random_sand : Vector2 = sand.pick_random()
	var search : Vector2
	for y in range(-4, 4):
		for x in range(-4, 4):
			var plusx = random_sand.x + x
			var plusy = random_sand.y + y
			search = Vector2(plusx, plusy)
			near_sand.append(search)

func get_shop_id(value):
	shop_id = value

func show_shop_text(value : bool) -> void:
	player_in_range_of_shop = value
	if value == true:
		shop_button.show()
	else:
		shop_button.hide()

func square_bump(nx: float, ny: float) -> float:
	return 1.0 - (1.0 - nx * nx) * (1.0 - ny * ny)

func euclidean_squared(nx: float, ny: float) -> float:
	return min(1.0, (nx * nx + ny * ny) / sqrt(2.0))

func superellipse_falloff(x: float, y: float) -> float:
	return 1.0 - sqrt(pow(x, 4.0) + pow(y, 4.0))

func hyperbolic_falloff(x: float, y: float, c: float) -> float:
	var numerator := sqrt(x * x + y * y + c * c) - c
	var denominator := sqrt(1.0 + c * c) - c
	return 1.0 - numerator / denominator

func is_land(e: float) -> bool:
	return e >= land_level

func is_sand(e: float) -> bool:
	#if e > water_level && e < sand_level:
	return e > sand_level && e <= land_level

func water_depth(e: float) -> String:
	if e < d_water_level:
		return "Deep"
	elif e >= d_water_level && e < m_water_level:
		return "Medium"
	elif e < sand_level:
		return "Shallow"
	else:
		return "Error in water depth func"

func circle_mask(nx: float, ny: float) -> float:
	# +1 at the center, 0 at island_radius, flattened beyond it (article's gradient)
	var g := 1.0 - sqrt(nx * nx + ny * ny) / island_radius
	if g < 0.0:
		g /= 20.0
	return g

func set_zoom_level(z: float) -> void:
	camera.zoom = Vector2(z, z)
	var zoomed_out := z < 0.5          # Change to be a ui canvas layer 
	tile_map.visible = not zoomed_out
	map_overview.visible = zoomed_out
