extends Area2D

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

#change spawn box to only cover center archipelago or something
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	collision_shape_2d.shape.size = Vector2(Global.mapw * Global.tilesize, Global.maph * Global.tilesize)
	collision_shape_2d.position = Vector2((Global.mapw * Global.tilesize) / 2, (Global.maph * Global.tilesize) / 2)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
