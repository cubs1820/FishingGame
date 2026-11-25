extends CanvasLayer

@onready var map_rect: TextureRect = $PanelContainer/MarginContainer/MapRect
@onready var map_popup: CanvasLayer = $"."
@onready var player_icon: TextureRect = $"PanelContainer/MarginContainer/MapRect/Player Icon"
@onready var panel_container: PanelContainer = $PanelContainer
var SHOP_ICON_FOR_MAP = preload("uid://dpvowl8ygl1m2")
var sushi_icon = preload("res://Scenes/SushiShop/sushi_shop_map_icon.tscn")
var tackle_shops_added : int = 0
var sushi_shops_added : int = 0

var player_pos_tile_data
var player_xy : Vector2

var shop_location : Vector2

func _ready() -> void:
	SignalBus.send_player_pos.connect(player_pos)
	if !get_tree().get_first_node_in_group("Map"):
		add_to_group("Map")

func player_pos(data) -> void:
	player_xy = data

func _process(_delta: float) -> void:
	if map_popup:
		map_rect.texture = TestSaveload.map.map_texture
		
		player_icon.position = player_xy * map_rect.size - player_icon.size / 2
		add_shops_to_map()
		add_sushi_shops_to_map()
		
		if Global.moving:
			start_fade()
		else:
			end_fade()

func start_fade() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(panel_container, "modulate", Color(1,1,1,.2), 0.2)

func end_fade() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(panel_container, "modulate", Color(1,1,1,1), 0.2)

func add_shops_to_map() -> void:
	#print("Shop array from testsave: ", TestSaveload.map.shops)
	#print("trans array from testsave: ", TestSaveload.map.translated_shop_pos)
	while tackle_shops_added < TestSaveload.map.translated_shop_pos.size():
		for i in TestSaveload.map.translated_shop_pos.size():
			var pos = TestSaveload.map.translated_shop_pos[i]
			var shop_icon = SHOP_ICON_FOR_MAP.instantiate()
			map_rect.add_child(shop_icon)
			shop_icon.position = pos * map_rect.size - shop_icon.size / 2
			tackle_shops_added += 1

func add_sushi_shops_to_map() -> void:
	while sushi_shops_added < TestSaveload.map.translated_sushi_shops.size():
		for i in TestSaveload.map.translated_sushi_shops.size():
			var pos = TestSaveload.map.translated_sushi_shops[i]
			var shop_icon = sushi_icon.instantiate()
			map_rect.add_child(shop_icon)
			shop_icon.position = pos * map_rect.size - shop_icon.size / 2
			sushi_shops_added += 1
