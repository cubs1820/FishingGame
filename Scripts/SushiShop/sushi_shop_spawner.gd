extends Node2D

@onready var spawned_shops_node: Node2D = $"Spawned Shops"
# Player spawn area collision shape
@onready var collision_shape_2d: CollisionShape2D = $"../Player Spawn Area/CollisionShape2D"
@onready var no_spawn_area: CollisionShape2D = $"Area2D/No spawn area"

var shop
var spawned_shops : int = 0
var num_of_shops_to_spawn : int = 8
var spawned_shop_locations : Array = []

var sand_array : Array = []
var land_array : Array = []
var possible_spawns_array : Array = []

func _ready() -> void:
	SignalBus.sand_tiles.connect(get_sand_data)
	SignalBus.land_tiles.connect(get_land_data)
	

func _process(_delta: float) -> void:
	sushi_shop_spawn()

func get_sand_data(data) -> void:
	sand_array = data
	var appended : int = 0
	if appended == 0:
		possible_spawns_array.append_array(sand_array)
		appended = 1

func get_land_data(data) -> void:
	land_array = data
	var appended : int = 0
	if appended == 0:
		possible_spawns_array.append_array(land_array)
		appended = 1

func pos_in_area(pposition : Vector2):
	var rect : Rect2 = Rect2(to_global(collision_shape_2d.position), collision_shape_2d.shape.size)
	
	return rect.has_point(pposition)

func pick_loc() -> Vector2:
	if possible_spawns_array:
		var possible_spawn = possible_spawns_array.pick_random()
		possible_spawn.x *= Global.tilesize
		possible_spawn.y *= Global.tilesize
		return possible_spawn
	else:
		print("Error from sushi shop spawner script", error_string(1))
		return Vector2(0, 0)

func spawn_shop() -> void:
	var possible_spawn = pick_loc()
	if pos_in_area(possible_spawn):
		spawned_shop_locations.append(possible_spawn)
		if spawned_shops == 0:
			shop = Global.sushi_shop_scene.instantiate()
			shop.global_position = possible_spawn
			TestSaveload.map.sushi_shops.append(shop.position)
			spawned_shops_node.add_child(shop)
			spawned_shops += 1
		elif pos_not_near_other_shop(possible_spawn) == true && pos_in_area(possible_spawn):
				shop = Global.sushi_shop_scene.instantiate()
				shop.global_position = possible_spawn
				TestSaveload.map.sushi_shops.append(shop.position)
				spawned_shops_node.add_child(shop)
				spawned_shops += 1
				print("Shops spawned: ", spawned_shops)

func pos_not_near_other_shop(pposition : Vector2) -> bool:
	for i in spawned_shop_locations.size():
		for b in spawned_shop_locations.size():
			var no_spawn_collision_shape : Rect2 = Rect2(to_global(spawned_shop_locations[b]), no_spawn_area.shape.size)
			if no_spawn_collision_shape.has_point(pposition):
				return false
			else:
				return true
	return false

func sushi_shop_spawn_from_save() -> void:
	for i in TestSaveload.map.sushi_shops.size():
		shop = Global.sushi_shop_scene.instantiate()
		shop.global_position = TestSaveload.map.sushi_shops[i]
		spawned_shops_node.add_child(shop)
		spawned_shops += 1

func sushi_shop_spawn() -> void:
	while spawned_shops < num_of_shops_to_spawn:
		if TestSaveload.map.new_game == true:
			spawn_shop()
		else:
			sushi_shop_spawn_from_save()
	SignalBus.sushi_shop_spawned.emit()
