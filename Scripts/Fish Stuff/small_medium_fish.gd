extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var fish: CharacterBody2D = $"."
@export var resource : FishResource
@export var curve_resource : Resource
var wander_timer : float
var speed : int
var data
var num : int = 0
var fish_name
var fish_size : Array = []


func _ready() -> void:
	fish_name = resource.pick_fish()
	var sprite = resource.fish_list[fish_name]["Texture"]
	sprite_2d.set_texture(sprite)
	var curve_file = "res://Scripts/Fish Stuff/Size Curves/"
	curve_file += fish_name
	curve_file += ".tres"
	print(curve_file)
	curve_resource.set_curve(load(curve_file))
	fish_size = curve_resource.get_weight() # pos 0 is length, 1 is weight
	

func _process(_delta: float) -> void:
	pass

func _physics_process(_delta: float) -> void:
	move_and_slide()

func send_fish_info(caught):
	if caught == true && num == 0:
		num += 1
		#data = resource.send_fish_data(resource.size)
		#FishSignals.fish_info.emit(data)
		var dict_size = PlayerStats.dict_inventory["Fish"].size()
		var new_entry : Dictionary = {}
		PlayerStats.dict_inventory["Fish"][dict_size] = new_entry
		PlayerStats.dict_inventory["Fish"][dict_size]["Species"] = fish_name
		PlayerStats.dict_inventory["Fish"][dict_size]["Length"] = fish_size[0]
		PlayerStats.dict_inventory["Fish"][dict_size]["Weight"] = fish_size[1]
		print(PlayerStats.dict_inventory["Fish"])
		num = 0
