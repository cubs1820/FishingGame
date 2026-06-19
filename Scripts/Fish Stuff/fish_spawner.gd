extends Node2D

@export var max_fish : int = 8
@onready var main: Main = $".."

var fish
var fish_count : int

@onready var fish_spawn_box: Area2D = $"../Player/Fish Spawn Box"
@onready var player: CharacterBody2D = $"../Player"
@onready var spawned_fish: Node2D = $SpawnedFish
@onready var collision_shape_2d: CollisionShape2D = $"../Player/Fish Spawn Box/CollisionShape2D"
@onready var tile_map_layer: TileMapLayer = $"../TileMapLayer"

@onready var spawnArea = collision_shape_2d.shape.extents
@onready var origin = collision_shape_2d.global_position - spawnArea


func spawn_fish() -> void:
	var spawned : bool = false
	var spawn_size : Vector2 = collision_shape_2d.shape.size
	var attempts : int = 0
	
	while not spawned:
		fish = Global.temp_fish.instantiate()
		fish.global_position = random_pos_in_shape(collision_shape_2d.shape)
		var cell = tile_map_layer.local_to_map(fish.global_position)
		var cell_data = tile_map_layer.get_cell_tile_data(cell)
		
		if cell_data && cell_data.get_custom_data("Water"):
			spawned_fish.add_child(fish)
			spawned = true
		else:
			pass
			#print("Trying new fish spawn location")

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
