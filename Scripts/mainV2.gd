extends Node2D
class_name Main

@onready var player: CharacterBody2D = $Player
@onready var tile_map: TileMapLayer = $TileMapLayer
@onready var camera: Camera2D = $Camera2D
@onready var pole: CharacterBody2D = $Player/Pole
@onready var rod_tip: Node2D = $"Player/Pole/PoleSprite/Rod Tip"
@onready var state_machine: StateMachine = $Player/StateMachine
@onready var player_spawn_area: CollisionShape2D = $"Player Spawn Area/CollisionShape2D"
@onready var cast_bar: TextureProgressBar = $HUD/CastBar
@export var mapw : int = 1000
@export var maph : int = 1000
@export var shop_button : Control
var player_spawn : Vector2i
@onready var hud_container: PanelContainer = $"HUD/HUD container"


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
var tackle_translated : int = 0
var sushi_translated : int = 0

var mouse_pos : Vector2 = DisplayServer.mouse_get_position()
var cast_state : bool

var player_scene = preload("res://Scenes/player.tscn")

var shop_interior_scene = preload("res://Scenes/TackleShop/testui.tscn")
var shop_id
var player_in_range_of_shop : bool = true
var inventory_scene = preload("res://Scenes/UI/inventory.tscn")
var zoomed_in : bool = true
 
@onready var sand_layer: TileMapLayer = $SandLayer
@onready var grass_layer: TileMapLayer = $GrassLayer

const T_WATER = 0
const T_SAND = 1
const T_GRASS = 2
const Wang_source_id = 2
var terrain = PackedByteArray()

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

var used_rect


@onready var bobber: RigidBody2D = $Player/Pole/FishLine/Bobber
var timer : float = 0.0

func _ready() -> void:
	Global.mapw = mapw
	Global.maph = maph
	camera.position_smoothing_enabled = false
	map_array = TestSaveload.map.map_array
	shop_button.hide()
	tackle_translated = 0

func start_generation() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
	
	await generate_biomes(Global.mapw, Global.maph)
	coord_search()
	if TestSaveload.map.new_game == true:
		get_spawn()
	else:
		player.position = TestSaveload.map.last_position
	
	used_rect = tile_map.get_used_rect()
	SignalBus.main_ready.emit(player_spawn)
	SignalBus.player_entered_shop_zone.connect(show_shop_text)
	SignalBus.pass_shop_identity.connect(get_shop_id)
	SignalBus.shops_spawned.connect(translate_shop_position)
	SignalBus.sushi_shop_spawned.connect(translate_sushi_shop_position)
	process_mode = Node.PROCESS_MODE_INHERIT

func _shortcut_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Interact") && player_in_range_of_shop == true && shop_id != null && Global.shopping == false:
		@warning_ignore("standalone_expression")
		var instantiate_shop = shop_interior_scene.instantiate()
		shop_id.add_child(instantiate_shop)
		Global.shopping = true
	elif Input.is_action_just_pressed("Interact") && Global.shopping == true:
		var shop_scene = shop_id.get_node("Shop_UI")
		shop_scene.queue_free()
		Global.shopping = false
	
	if Input.is_action_just_pressed("Open Inventory") && Global.inventory_open == false:
		var inv = Global.inventory_scene.instantiate()
		add_child(inv)
		inv.add_to_group("Inventory")
		Global.inventory_open = true
		if Global.map_open == true:
			SignalBus.m_key_pressed.emit()
	elif Input.is_action_just_pressed("Open Inventory") && Global.inventory_open == true:
		SignalBus.inv_key_pressed.emit()
	
	if Input.is_action_just_pressed("Open Menu") && Global.menu_open == false:
		var animation_player = $"In Game Menu".get_child(-1)
		animation_player.play("fade in")
		Global.menu_open = true
	elif Input.is_action_just_pressed("Open Menu") && Global.menu_open == true:
		var animation_player = $"In Game Menu".get_child(-1)
		animation_player.play("fade out")
		Global.menu_open = false
	
	if Input.is_action_just_pressed("Open Map"): # && Global.map_open == false:
		SignalBus.m_key_pressed.emit()
		
		if Global.inventory_open == true:
			SignalBus.inv_key_pressed.emit()

func _process(_delta):
	if tackle_translated == 1 && SignalBus.shops_spawned.is_connected(translate_shop_position):
		SignalBus.shops_spawned.disconnect(translate_shop_position)
	if sushi_translated == 1 && SignalBus.sushi_shop_spawned.is_connected(translate_sushi_shop_position):
		SignalBus.sushi_shop_spawned.disconnect(translate_sushi_shop_position)

func generate_biomes(w, h):
	terrain.resize(w * h)
	var tiles_placed : int = 0
	for x in w:
		for y in h:
			var pos = Vector2(x, y)
			var alt = map_array[0][x][y]
			if is_sand(alt) == true:
				#tile_map.set_cell(pos, 0, Vector2(0,2), 0)
				terrain[y * w + x] = T_SAND
				tiles_placed += 1
				sand.append(Vector2(x, y))
			elif is_land(alt) == true:
				#tile_map.set_cell(pos, 3, Vector2(0,0), 0)
				terrain[y * w + x] = T_GRASS
				tiles_placed += 1
				land.append(Vector2(x, y))
			else:
				match water_depth(alt):
					"Deep":
						tile_map.set_cell(pos, 0, Vector2(0, 0), 0)
						tiles_placed += 1
						d_water.append(Vector2(x, y))
						all_water.append(Vector2(x, y))
					"Medium":
						tile_map.set_cell(pos, 0, Vector2(0, 1), 0)
						tiles_placed += 1
						m_water.append(Vector2(x, y))
						all_water.append(Vector2(x, y))
					"Shallow":
						tile_map.set_cell(pos, 0, Vector2(0, 2), 0)
						tiles_placed += 1
						s_water.append(Vector2(x, y))
						all_water.append(Vector2(x, y))
			if tiles_placed % 25000 == 0:
				await get_tree().process_frame
	await build_wang_layers(w, h)
	#camera.position_smoothing_enabled = true
	SignalBus.sand_tiles.emit(sand)
	SignalBus.deep_water.emit(d_water)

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

func show_shop_text(value : bool) -> void: # Move this function somewhere more appropriate eventually
	player_in_range_of_shop = value
	if value == true:
		shop_button.show()
	else:
		shop_button.hide()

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

# Tackle Shop
func translate_shop_position() -> void:
	if tackle_translated == 0 && TestSaveload.map.translated_shop_pos.size() == 0:
		for i in TestSaveload.map.shops:
			var shop_tile_pos = tile_map.local_to_map(i)
			var tile_pos_normalized = Vector2(shop_tile_pos - used_rect.position) / Vector2(Global.mapw, Global.maph)
			TestSaveload.map.translated_shop_pos.append(tile_pos_normalized)
	tackle_translated = 1

# Sushi Shop
func translate_sushi_shop_position() -> void:
	if sushi_translated == 0 && TestSaveload.map.translated_sushi_shops.size() == 0:
		for i in TestSaveload.map.sushi_shops:
			var shop_tile_pos = tile_map.local_to_map(i)
			var tile_pos_normalized = Vector2(shop_tile_pos - used_rect.position) / Vector2(Global.mapw, Global.maph)
			TestSaveload.map.translated_sushi_shops.append(tile_pos_normalized)
	sushi_translated = 1

func terrain_at(x: int, y: int, w: int, h: int) -> int:
	if x < 0 or y < 0 or x >= w or y >= h:
		return T_WATER
	return terrain[y * w + x]

# Bit 0 = top-left, 1 = top-right, 2 = bottom-left, 3 = bottom-right
func wang_index(tl: int, tr: int, bl: int, br: int, min_t: int) -> int:
	return int(tl >= min_t) | (int(tr >= min_t) << 1) | (int(bl >= min_t) << 2) | (int(br >= min_t) << 3)

func build_wang_layers(w: int, h: int) -> void:
	var half_offset := Vector2.ONE * Global.tilesize * -0.5
	sand_layer.position = half_offset
	grass_layer.position = half_offset
	
	var placed := 0
	for x in range(w + 1):
		for y in range(h + 1):
			var tl := terrain_at(x - 1, y - 1, w, h)
			var tr := terrain_at(x, y - 1, w, h)
			var bl := terrain_at(x - 1, y, w, h)
			var br := terrain_at(x, y, w, h)
			
			var sand_idx := wang_index(tl, tr, bl, br, T_SAND)    # sand or grass counts as "sand layer filled"
			var grass_idx := wang_index(tl, tr, bl, br, T_GRASS)
			
			if sand_idx != 0:
				sand_layer.set_cell(Vector2i(x, y), Wang_source_id, Vector2i(sand_idx & 3, sand_idx >> 2))
			if grass_idx != 0:
				grass_layer.set_cell(Vector2i(x, y), Wang_source_id, Vector2i(grass_idx & 3, grass_idx >> 2))
				
			placed += 1
			if placed % 10000 == 0:
				await get_tree().process_frame
