extends Node

signal noise_type(type)

signal fractal_type(type)

signal arch_function(type)


# Slider vars
var center_mix = 0.7 # changes radius of archipelago 0 is larger, 1 smaller 0.7
var edge_mix = 0.8 # changes border land variation, 0 more variation, 1 more standard 0.8
var island_radius = 0.6   # radius of the circular gradient (1.0 = middle of map edge) 0.6
var blend_start = 0.5   # inside this radius: 100% circular-gradient center 0.5
var blend_end = 0.85 # 0.85 
var d_water_level = 0.80 # 0.8
var m_water_level = 0.88 # 0.88
var sand_level = 0.93 # 0.93
var land_level : float = 0.95 # 0.95

# Saved maps scene vars
signal map_save_pressed(button)
