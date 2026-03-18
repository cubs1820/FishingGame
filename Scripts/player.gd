extends CharacterBody2D

@onready var player : CharacterBody2D = $"."
@onready var terrain = $"../TerrainGeneration"

const SPEED = 5000
var last_direction: Vector2 = Vector2.RIGHT
var is_attacking: bool = false
var last_attack: String
var attack_sound: int

var accept_input : bool = true

func _ready() -> void:
	#set_player_position()
	#print(terrain.player_spawn)
	pass


func _physics_process(_delta: float) -> void:
		process_movement()
		move_and_slide()
	
func process_movement() -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	#player.position = Vector2i(403, 632)
	if direction != Vector2.ZERO:
		velocity = direction * SPEED
		last_direction = direction
	else:
		velocity = Vector2.ZERO
	
#func set_player_position() -> void:
	#player.position = terrain.player_spawn
	
