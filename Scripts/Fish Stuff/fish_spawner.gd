extends Node2D

@export var max_fish : int = 8
@onready var tml: TileMapLayer = $"../TileMapLayer"

var fish
var fish_count : int

@onready var fish_spawn_box: Area2D = $"../Player/Fish Spawn Box"
@onready var player: CharacterBody2D = $"../Player"
@onready var spawned_fish: Node2D = $SpawnedFish
@onready var collision_shape_2d: CollisionShape2D = $"../Player/Fish Spawn Box/CollisionShape2D"

@onready var spawnArea = collision_shape_2d.shape.extents
@onready var origin = collision_shape_2d.global_position -  spawnArea

# Tile Source ID's for checking spawn location
var water_tile : int = 4
var sand_tile : int = 1
var land_tile : int = 3

func spawn_fish() -> void:
	var spawned : bool = false
	#var spawn_size : Vector2 = collision_shape_2d.shape.size
	#var half_spawn : Vector2 = spawn_size / 2
	#var player_pos : Vector2 = player.global_position
	
	while not spawned:
		fish = Global.temp_fish.instantiate()
		fish.global_position = random_pos_in_shape(collision_shape_2d.shape)
		
		var check_fish_loc_in_tilemap : Vector2i = tml.local_to_map(tml.to_local(fish.global_position))
		var check_source_id : int = tml.get_cell_source_id(check_fish_loc_in_tilemap)
		#print("local to map coords: ", check_fish_loc_in_tilemap)
		#print("source id: ", check_source_id)
		if check_source_id == sand_tile || check_source_id == land_tile:
			pass
		elif check_source_id == water_tile:
			spawned_fish.add_child(fish)
			spawned = true

func random_pos_in_shape(shape : Shape2D):
	var rect_extents : Vector2 = shape.size / 2
	var rand_pos : Vector2 = Vector2.ZERO
	rand_pos.x = randf_range(-rect_extents.x + player.global_position.x, rect_extents.x + player.global_position.x)
	rand_pos.y = randf_range(-rect_extents.y + player.global_position.y, rect_extents.y + player.global_position.y)
	
	return rand_pos

func _on_timer_timeout() -> void:
	if fish_count < max_fish:
		spawn_fish()

func _process(delta: float) -> void:
	fish_count = spawned_fish.get_child_count()
