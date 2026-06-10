extends Camera2D

@onready var camera: Camera2D = $"."
@onready var player: CharacterBody2D = $"../Player"
@onready var tile_map_layer: TileMapLayer = $"../TileMapLayer"

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	if player != null:
		camera.global_position = player.global_position
	else:
		pass
