extends Node2D

@onready var player: CharacterBody2D = $Player



func _ready() -> void:
	
	player.position = TerrainGeneration.player_spawn
