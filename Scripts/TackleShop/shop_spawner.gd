extends Node2D

@onready var spawned_shops_node: Node2D = $SpawnedShops
@onready var collision_shape_2d: CollisionShape2D = $"../Player Spawn Area/CollisionShape2D"

var sand : Array = []
var shop
var spawned_shops : int = 0
var num_of_shops_to_spawn : int = 15
var spawned_shop_locations : Array = []


func _ready() -> void:
	SignalBus.sand_tiles.connect(get_sand_data)
	#TestSaveload.map.shops.clear()

func _process(_delta: float) -> void:
	spawned_shops = spawned_shops_node.get_child_count()
	
	fish_shop_spawn()

func get_sand_data(sand_array : Array):
	sand = sand_array


func pick_sand():
	var possible_spawn = sand.pick_random()
	possible_spawn.x *= Global.tilesize
	possible_spawn.y *= Global.tilesize
	return possible_spawn

func fish_shop_spawn() -> void:
	while spawned_shops < num_of_shops_to_spawn:
		spawn_shop()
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
	#print("spawn_shop func started")
	var possible_spawn = pick_sand()
	if pos_in_area(possible_spawn):
		spawned_shop_locations.append(possible_spawn)
		if num_of_shops_to_spawn == 0:
			shop = Global.tackle_shop.instantiate()
			#shop.add_to_group("TackleShops")
			shop.global_position = possible_spawn
			TestSaveload.map.shops.append(shop.position)
			spawned_shops_node.add_child(shop)
			spawned_shops += 1
		else:
			while pos_not_near_other_shop(possible_spawn) == true && pos_in_area(possible_spawn):
				possible_spawn = pick_sand()
				shop = Global.tackle_shop.instantiate()
				#shop.add_to_group("TackleShops")
				shop.global_position = possible_spawn
				TestSaveload.map.shops.append(shop.position)
				spawned_shops_node.add_child(shop)
				spawned_shops += 1
