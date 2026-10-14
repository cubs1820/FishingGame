extends Control

@onready var texture_rect: TextureRect = $"Map Preview Outline/MarginContainer/TextureRect"


# Map generation vars
@export var center_mix := 0.7
@export var edge_mix := 0.95
@export var island_radius := 0.6   # radius of the circular gradient (1.0 = middle of map edge)
@export var blend_start := 0.5     # inside this radius: 100% circular-gradient center
@export var blend_end := 0.85 
@export var d_water_level := 0.80
@export var m_water_level := 0.88
@export var sand_level := 0.93
@export var land_level : float = 0.95
var map_array 
var noise := FastNoiseLite.new()
var mapw : int = 1000
var maph : int = 1000

# Map gen and spawn arrays
var water_spawns : Array = []
var near_sand : Array = []
var all_water : Array = []
var s_water : Array = []
var m_water : Array = []
var d_water : Array = []
var land : Array = []
var sand : Array = []

func _ready() -> void:
	Global.mapw = mapw
	Global.maph = maph

func _process(_delta: float) -> void:
	pass

func generate_elevation() -> Array:
	noise.noise_type = FastNoiseLite.TYPE_PERLIN
	noise.seed = randi()
	noise.fractal_type = FastNoiseLite.FRACTAL_PING_PONG
	noise.frequency = 0.01

	var map := []
	for y in maph:
		var row := []
		for x in mapw:
			var base := noise.get_noise_2d(x, y) + 1.0
			var nx := 2.0 * x / mapw - 1.0
			var ny := 2.0 * y / maph - 1.0

			# Edge treatment: same as your original else-branch
			var e_edge := lerpf(base, 1.0 - hyperbolic_falloff(nx, ny, 0.0), edge_mix)
			# Center treatment: circular gradient
			var e_center := lerpf(base, 1.0 - euclidean_squared(nx, ny), center_mix)

			# Smooth hand-off by distance from the middle
			var r := sqrt(nx * nx + ny * ny)
			var w := 1.0 - smoothstep(blend_start, blend_end, r)
			row.append(lerpf(e_edge, e_center, w))
		map.append(row)
	return map


func create_map() -> void:
	var img = Image.create(mapw, maph, false, Image.FORMAT_RGB8)
	for y in maph:
		for x in mapw:
			var map_data = map_array[x][y]
			var color : Color
			if map_data >= land_level:
				color = Color8(34, 139, 34)
			elif map_data > sand_level:
				color = Color8(238, 214, 175)
			elif map_data >= m_water_level:
				color = Color8(100, 170, 230)    # shallow
			elif map_data >= d_water_level:
				color = Color8(65, 105, 225)     # medium
			else:
				color = Color8(25, 50, 140)      # deep
			img.set_pixel(x, y, color)
	
	var image_texture = ImageTexture.create_from_image(img)
	texture_rect.texture = image_texture


func square_bump(nx: float, ny: float) -> float:
	return 1.0 - (1.0 - nx * nx) * (1.0 - ny * ny)

func euclidean_squared(nx: float, ny: float) -> float:
	return min(1.0, (nx * nx + ny * ny) / sqrt(2.0))

func superellipse_falloff(x: float, y: float) -> float:
	return 1.0 - sqrt(pow(x, 4.0) + pow(y, 4.0))

func hyperbolic_falloff(x: float, y: float, c: float) -> float:
	var numerator := sqrt(x * x + y * y + c * c) - c
	var denominator := sqrt(1.0 + c * c) - c
	return 1.0 - numerator / denominator

func is_land(e: float) -> bool:
	return e >= land_level

func is_sand(e: float) -> bool:
	#if e > water_level && e < sand_level:
	return e > sand_level && e <= land_level

func water_depth(e: float) -> String:
	if e < d_water_level:
		return "Deep"
	elif e >= d_water_level && e < m_water_level:
		return "Medium"
	elif e < sand_level:
		return "Shallow"
	else:
		return "Error in water depth func"

func circle_mask(nx: float, ny: float) -> float:
	# +1 at the center, 0 at island_radius, flattened beyond it
	var g := 1.0 - sqrt(nx * nx + ny * ny) / island_radius
	if g < 0.0:
		g /= 20.0
	return g


func _on_generate_pressed() -> void:
	map_array = generate_elevation()
	create_map()
