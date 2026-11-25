extends Node2D

@onready var spawned_shops_node: Node2D = $SpawnedShops
@onready var collision_shape_2d: CollisionShape2D = $"../Player Spawn Area/CollisionShape2D"

var sand : Array = []
var shop
var spawned_shops : int = 0
var num_of_shops_to_spawn : int = 15
var spawned_shop_locations : Array = []

# Change shop spawn func to avoid each shops no spawn zone instead of the garbage func that is used now

func _ready() -> void:
	SignalBus.sand_tiles.connect(get_sand_data)
	

func _process(_delta: float) -> void:
	fish_shop_spawn()

func get_sand_data(sand_array : Array):
	sand = sand_array

func pick_sand() -> Vector2:
	var possible_spawn = sand.pick_random()
	possible_spawn.x *= Global.tilesize
	possible_spawn.y *= Global.tilesize
	return possible_spawn

func fish_shop_spawn() -> void:
	while spawned_shops < num_of_shops_to_spawn:
		if TestSaveload.map.new_game == true:
			spawn_shop()
		else:
			fish_shop_spawn_from_save()
	SignalBus.shops_spawned.emit()
	#print("shops spawn signal emitted")

func pos_in_area(pposition : Vector2):
	var rect : Rect2 = Rect2(to_global(collision_shape_2d.position), collision_shape_2d.shape.size)
	
	return rect.has_point(pposition)

func pos_not_near_other_shop(pposition : Vector2) -> bool:
	for i in spawned_shop_locations.size():
		if spawned_shop_locations[i].distance_to(pposition) > 100:
			return true
		else:
			return false
	return false

func spawn_shop() -> void:
	var possible_spawn = pick_sand()
	if pos_in_area(possible_spawn):
		spawned_shop_locations.append(possible_spawn)
		if spawned_shops == 0:
			shop = Global.tackle_shop.instantiate()
			shop.global_position = possible_spawn
			TestSaveload.map.shops.append(shop.position)
			spawned_shops_node.add_child(shop)
			spawned_shops += 1
		else:
			while pos_not_near_other_shop(possible_spawn) == true && pos_in_area(possible_spawn):
				possible_spawn = pick_sand()
				shop = Global.tackle_shop.instantiate()
				shop.global_position = possible_spawn
				TestSaveload.map.shops.append(shop.position)
				spawned_shops_node.add_child(shop)
				spawned_shops += 1

func fish_shop_spawn_from_save() -> void:
	for i in TestSaveload.map.shops.size():
		shop = Global.tackle_shop.instantiate()
		shop.global_position = TestSaveload.map.shops[i]
		spawned_shops_node.add_child(shop)
		spawned_shops += 1
