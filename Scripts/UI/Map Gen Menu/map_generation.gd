extends Control

@onready var texture_rect: TextureRect = $"Map Preview Outline/MarginContainer/TextureRect"


# Map generation vars
#var center_mix = 0.7 # changes radius of archipelago 0 is larger, 1 smaller
#var edge_mix = 0.8 # changes border land variation, 0 more variation, 1 more standard
#var island_radius = 0.6   # radius of the circular gradient (1.0 = middle of map edge) 0.6
#var blend_start = 0.5   # inside this radius: 100% circular-gradient center 0.5
#var blend_end = 0.85 # 0.85 
#var d_water_level = 0.80 # 0.8
#var m_water_level = 0.88 # 0.88
#var sand_level = 0.93 # 0.93
#var land_level : float = 0.95 # 0.95

var map_array 
var noise := FastNoiseLite.new()
var mapw : int = 1000
var maph : int = 1000
var noise_name
var fractal_type
var arch_func_string
var arch_func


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
	MapGenG.noise_type.connect(get_noise_signal)
	MapGenG.fractal_type.connect(get_fractal)
	MapGenG.arch_function.connect(get_archipelago_func)

func generate_elevation() -> Array:
	noise.seed = randi() # add seed text box to set seed or have it be random
	noise.frequency = 0.01 # add slider, also add slider for hyperbolic falloff if it is selected to set var c
	if arch_func_string == null:
		arch_func_string = "euclid"
	var map := []
	for y in maph:
		var row := []
		for x in mapw:
			var base := noise.get_noise_2d(x, y) + 1.0
			var nx := 2.0 * x / mapw - 1.0
			var ny := 2.0 * y / maph - 1.0
			
			# Edge treatment: same as your original else-branch
			var e_edge := lerpf(base, 1.0 - hyperbolic_falloff(nx, ny, 0.0), MapGenG.edge_mix)
			set_archipelago_func(arch_func_string, nx, ny, 0)
			# Center treatment: circular gradient
			var e_center
			if arch_func_string == "circle":
				e_center = lerpf(base, arch_func, MapGenG.center_mix)
			else:
				e_center = lerpf(base, 1.0 - arch_func, MapGenG.center_mix)
			
			# Smooth hand-off by distance from the middle
			var r := sqrt(nx * nx + ny * ny)
			var w := 1.0 - smoothstep(MapGenG.blend_start, MapGenG.blend_end, r)
			row.append(lerpf(e_edge, e_center, w))
		map.append(row)
	return map


func create_map() -> void:
	var img = Image.create(mapw, maph, false, Image.FORMAT_RGB8)
	for y in maph:
		for x in mapw:
			var map_data = map_array[x][y]
			var color : Color
			if map_data >= MapGenG.land_level:
				color = Color8(34, 139, 34)
			elif map_data > MapGenG.sand_level:
				color = Color8(238, 214, 175)
			elif map_data >= MapGenG.m_water_level:
				color = Color8(100, 170, 230)    # shallow
			elif map_data >= MapGenG.d_water_level:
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


func circle_mask(nx: float, ny: float) -> float:
	# +1 at the center, 0 at island_radius, flattened beyond it
	var g = 1.0 - sqrt(nx * nx + ny * ny) / MapGenG.island_radius
	if g < 0.0:
		g /= 20.0
	return g

func get_noise_signal(type):
	noise_name = type

func get_fractal(type):
	fractal_type = type

func get_archipelago_func(type):
	arch_func_string = type
	#print(arch_func_string)

func set_noise(type):
	match type:
		"perlin":
			noise.noise_type = FastNoiseLite.TYPE_PERLIN
		"simplex":
			noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
		"simplex smooth":
			noise.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
		"cellular":
			noise.noise_type = FastNoiseLite.TYPE_CELLULAR
		"value":
			noise.noise_type = FastNoiseLite.TYPE_VALUE
		"value cubic":
			noise.noise_type = FastNoiseLite.TYPE_VALUE_CUBIC

func set_fractal(type):
	match type:
		"none":
			noise.fractal_type = FastNoiseLite.FRACTAL_NONE
		"fbm":
			noise.fractal_type = FastNoiseLite.FRACTAL_FBM
		"ridged":
			noise.fractal_type = FastNoiseLite.FRACTAL_RIDGED
		"ping-pong":
			noise.fractal_type = FastNoiseLite.FRACTAL_PING_PONG

func set_archipelago_func(string, x1, y1, c):
	match string:
		"square":
			arch_func = square_bump(x1, y1)
		"euclid":
			arch_func = euclidean_squared(x1, y1)
		"super":
			arch_func = superellipse_falloff(x1, y1)
		"hyper":
			arch_func = hyperbolic_falloff(x1, y1, c)
		"circle":
			arch_func = circle_mask(x1, y1)

func _on_generate_pressed() -> void:
	set_noise(noise_name)
	set_fractal(fractal_type)
	map_array = generate_elevation()
	create_map()


func _on_save_map_pressed() -> void:
	for i in Global.generated_maps.save_array_size:
		if Global.generated_maps.num_save_slots[i].is_empty():
			Global.generated_maps.num_save_slots[i] = map_array
			print(Global.generated_maps.num_save_slots[i])
			break
