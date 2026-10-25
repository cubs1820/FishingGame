extends CanvasLayer

@onready var map_rect: TextureRect = $PanelContainer/MarginContainer/MapRect
@onready var map_popup: CanvasLayer = $"."
@onready var player_icon: TextureRect = $"PanelContainer/MarginContainer/MapRect/Player Icon"
@onready var panel_container: PanelContainer = $PanelContainer


var player_pos_tile_data
var player_xy : Vector2
var player_velo : Vector2
var old_velo : Vector2 = Vector2.ZERO
var used_rect
var rect_pixel_size

func _ready() -> void:
	SignalBus.send_player_pos.connect(player_pos)
	SignalBus.player_velo.connect(get_player_velo)

func get_player_velo(value) -> void:
	player_velo = value

func player_pos(data) -> void:
	player_xy = data

func _process(_delta: float) -> void:
	if map_popup:
		map_rect.texture = TestSaveload.map.map_texture
		
		player_icon.position = player_xy * map_rect.size - player_icon.size / 2
		
		if Global.moving:
			panel_container.modulate = Color(1,1,1,0.3)
		else:
			panel_container.modulate = Color(1,1,1,1)


func _on_close_map_pressed() -> void:
	self.queue_free()
