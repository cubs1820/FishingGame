extends Node2D

@onready var player: CharacterBody2D = $Player

#@onready var tile_map_layer: TileMapLayer = $TerrainGeneration/TileMapLayer


func _ready() -> void:
	#print(TerrainGeneration.player_spawn.x)
	#generate_tilemap()
	#player.position = TerrainGeneration.player_spawn
	pass

func generate_tilemap() -> void:
	pass
	#for x in range(TerrainGeneration.map_array.size()):
		#for y in range(TerrainGeneration.map_array[x].size()):
			#if TerrainGeneration.map_array[x][y] > TerrainGeneration.median:
				##Water Tile
				#TerrainGeneration.map_layer.set_cell(Vector2i(x,y), 2, Vector2i(0,0), 0)
				#TerrainGeneration.water.append(Vector2i(x, y))
			#if TerrainGeneration.map_array[x][y] < TerrainGeneration.median:
				##Land Tile
				#TerrainGeneration.map_layer.set_cell(Vector2i(x,y), 0, Vector2i(0,0), 0)
				#TerrainGeneration.land.append(Vector2i(x, y))
			#if TerrainGeneration.map_array[x][y] == TerrainGeneration.median:
				##Sand Tile
				#TerrainGeneration.map_layer.set_cell(Vector2i(x, y), 1, Vector2i(0,0), 0)
				#TerrainGeneration.sand.append(Vector2i(x, y))
