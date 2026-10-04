extends Node2D
class_name Main

@onready var player: CharacterBody2D = $Player
@onready var tile_map: TileMapLayer = $TileMapLayer
@onready var pole: CharacterBody2D = $Player/Pole
@onready var rod_tip: Node2D = $"Player/Pole/PoleSprite/Rod Tip"
@onready var state_machine: StateMachine = $Player/StateMachine
@onready var left_edge: CollisionShape2D = $"Left Edge/CollisionShape2D"
@onready var top_edge: CollisionShape2D = $"Top Edge/CollisionShape2D"
@onready var bot_edge: CollisionShape2D = $"Bot Edge/CollisionShape2D"
@onready var right_edge: CollisionShape2D = $"Right Edge/CollisionShape2D"
@onready var player_spawn_area: CollisionShape2D = $"Player Spawn Area/CollisionShape2D"


@onready var cast_bar: TextureProgressBar = $Camera2D/CastBar

@export var mapw : int = 600
@export var maph : int = 600
var mapw_20 = mapw + 20
var maph_20 = maph + 20
var _map_size

var noise_map
var outer_edge_map
var outer_edge_layer = {}
var altitude_noise_layer = {}

@export var shop_button : Control
@export var freq : float = 0.004 # Good gen(freq, seed, octave, lac): (.009, 7272727, 10, 2), (.009, 69420, 10, 2)
@export var seedd : int  # 1345
@export var octave : int = 0
@export var lacunarity : int = 0
#@export var gain : float = 0
#@export var amplitude : float = 1


var player_spawn : Vector2i
var tilesize : int = 16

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

# Draw Fishing Line vars
var fish_line : Line2D
@onready var camera: Camera2D = $Camera2D

var shop_interior_scene = preload("res://Scenes/TackleShop/testui.tscn")
var shop_id
var player_in_range_of_shop : bool = true
var inventory_scene = preload("res://Scenes/UI/inventory.tscn")

func _ready() -> void:
	shop_button.hide()
	outer_edge_layer = generate_noisemap2()
	altitude_noise_layer = generate_noisemap(seedd, freq, octave, lacunarity)
	create_map_border(mapw_20, maph_20)
	generate_biomes(mapw, maph)
	coord_search()
	get_spawn()
	SignalBus.main_ready.emit(player_spawn)
	SignalBus.player_entered_shop_zone.connect(show_shop_text)
	SignalBus.pass_shop_identity.connect(get_shop_id)


func _process(_delta):
	if Input.is_action_just_pressed("Interact") && player_in_range_of_shop == true && shop_id != null:
		@warning_ignore("standalone_expression")
		Global.shopping == true
		var instantiate_shop = shop_interior_scene.instantiate()
		shop_id.add_child(instantiate_shop)
	elif Input.is_action_just_pressed("Interact"):
		pass
	if Input.is_action_just_pressed("Open Inventory"):
		var instantiate_inventory = inventory_scene.instantiate()
		add_child(instantiate_inventory)
	#if Global.shopping == true:
		#get_tree().paused = true

func generate_noisemap(noise_seed, frequency, oct, lac):
	noise_map = FastNoiseLite.new()
	outer_edge_map = FastNoiseLite.new()
	noise_map.noise_type = FastNoiseLite.TYPE_PERLIN
	noise_map.seed = noise_seed
	noise_map.frequency = frequency
	noise_map.fractal_octaves = oct
	noise_map.fractal_lacunarity = lac
	#noise_map.fractal_gain = g
	var grid = {}
	for x in mapw:
		for y in maph:
			if y > 20 && x > 20:
				var val = abs(noise_map.get_noise_2d(x, y) * 2 - 1)
				var trunc_val = snappedf(val, 0.01)
				grid[Vector2(x, y)] = trunc_val
	
	return grid

func generate_noisemap2():
	outer_edge_map = FastNoiseLite.new()
	var grid2 = {}
	for x in mapw_20:
		for y in maph_20:
			var val = abs(outer_edge_map.get_noise_2d(x, y) * 2 - 1)
			var trunc_val = snappedf(val, 0.01)
			grid2[Vector2(x, y)] = trunc_val
	#print(grid2)
	return grid2

func generate_biomes(width, height):
	for x in width:
		for y in height:
			var pos = Vector2(x, y)
			if x > 20 && y > 20:
				var alt = altitude_noise_layer[pos]
				if alt < 0.9: # Deep 
					tile_map.set_cell(pos, 4, Vector2(0, 0), 0)
					d_water.append(Vector2(x, y))
					all_water.append(Vector2(x, y))
				elif alt >= 0.9 && alt < 1.1: # Medium Depth
					tile_map.set_cell(pos, 4, Vector2(0, 1), 0)
					m_water.append(Vector2(x, y))
					all_water.append(Vector2(x, y))
				elif alt >= 1.1 && alt < 1.22: # Shallow 
					tile_map.set_cell(pos, 4, Vector2(0, 2), 0)
					s_water.append(Vector2(x, y))
					all_water.append(Vector2(x, y))
				elif alt >= 1.22 && alt < 1.25: # Sand
					tile_map.set_cell(pos, 1, Vector2(0, 0), 0)
					sand.append(Vector2(x, y))
				else: # Land
					tile_map.set_cell(pos, 3, Vector2(0,0), 0)
					land.append(Vector2(x, y))
	_map_size = tile_map.get_used_rect()
	SignalBus.sand_tiles.emit(sand)

func create_map_border(w, h):
	for x in w:
		for y in h:
			var pos = Vector2(x,y)
			var alt2 = outer_edge_layer[pos]
			# Figure out how to make the border go land > sand with randomness
			if alt2 > 1:
				tile_map.set_cell(pos, 3, Vector2(0,0), 0)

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
		possible_spawn.x *= tilesize
		possible_spawn.y *= tilesize
		if position_in_r(possible_spawn) == true:
			player_spawn = possible_spawn
			#print("player spawn", player_spawn)
		else:
			#get_spawn()
			print("Spawn point not in spawn box")
			coord_search()
			get_spawn()
	attempts += 1
	if attempts > 5:
		print("Max attempts reached")
		return

func position_in_r(position1: Vector2) -> bool:
	var rec : RectangleShape2D = player_spawn_area.shape
	var size : Vector2 = rec.size
	
	var t_left : Vector2 = player_spawn_area.global_position - (size / 2)
	var rect : Rect2 = Rect2(t_left, size)
	#print("rect: ", rect.size)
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
	
