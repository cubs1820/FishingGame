extends CanvasLayer

@onready var texture_rect: TextureRect = $PanelContainer/MarginContainer/TextureRect
@onready var map_popup: CanvasLayer = $"."

var player_pos_tile_data
var player_xy : Vector2
var image_texture


func _ready() -> void:
	SignalBus.send_player_pos.connect(player_pos)
	#texture1 = TestSaveload.map.map_img

func player_pos(data) -> void:
	player_xy = data / 16

func _process(_delta: float) -> void:
	if map_popup:
		texture_rect.texture = set_player_pos_on_map(player_xy)
	#texture_rect.texture = texture1

func set_player_pos_on_map(pos) -> Texture2D:
	var image = TestSaveload.map.img
	var sizex : Array = range(-20 ,20)
	var sizey : Array = range(-20 ,20)
	for i in sizey:
		for d in sizex:
			image.set_pixel(pos.x + d, pos.y + i, Color.RED)
		image_texture = ImageTexture.create_from_image(image)
	return image_texture
