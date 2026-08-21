extends Node2D

#MAKE MORE NEW STATIC BODIES AND MAKE THEM SMALLER / WHEN CASTING STARTS REMOVE THEM/DISABLE THEM 
#SO THAT THEY DONT MESS WITH THE LINE2D AND BOBBER

@export var rope_length : float = 8
@export var constrain : float = 1 # distance between points
@export var gravity : Vector2 = Vector2(0, 9.8)
@export var dampening : float = 0.9
@export var startPin : bool = true
@export var endPin : bool = true

@onready var fish_line: Node2D = $"."
@onready var pole: CharacterBody2D = $".."
@onready var rod_tip:Node2D = $"../PoleSprite/Rod Tip"

@onready var line2d: Line2D = $Line2D
#@onready var bobber: RigidBody2D = $Bobber
#onready var bobSprite: Sprite2D = $Bobber/Sprite2D
#@onready var pole: CharacterBody2D = $".."
@onready var bobber: RigidBody2D = $Bobber


var pole_sprite
var player

var pole_tip : Vector2

var pos : PackedVector2Array
var posPrev : PackedVector2Array
var pointCount : int

var cast_power : float
var has_landed : bool = false
var bob_velo : Vector2
var distance_traveled : float
var bob_lp : Vector2


func _ready() -> void:
	#pole_sprite = pole.get_child(0)
	#rod_tip = pole_sprite.get_child(0)
	SignalBus.cast_power.connect(power)
	SignalBus.bobber_landed.connect(bobbber_landed)
	#SignalBus.bobber_position.connect(bob_velocity)
	#SignalBus.bobber_land_position.connect(bob_land_pos)
	#SignalBus.rod_tip_pos.connect(rod_tip_update)
	pointCount = get_pointCount(rope_length)
	resize_arrays()
	init_position()
	

func get_pointCount(distance : float) -> int:
	return int(ceil(distance / constrain))

func resize_arrays() -> void:
	pos.resize(pointCount)
	posPrev.resize(pointCount)

func init_position() -> void:
	for i in range(pointCount):
		pos[i] = to_local(rod_tip.global_position) + Vector2(constrain * i, 0)
		posPrev[i] = to_local(rod_tip.global_position) + Vector2(constrain * i, 0)
	position = Vector2.ZERO

func _process(delta : float) -> void:
	pos.set(0, to_local(rod_tip.global_position))
	update_points(delta)
	#draw_line1()
	update_constraint()
	pos.set(pos.size() - 1, to_local(bobber.global_position))
	
	if has_landed == true:
		bobber.freeze = true
	
	#update_constraint()  #can call again to tighten rope
	
	#parent = self.get_parent()
	#print(parent)
	
	
	# send points to line2d for drawing
	line2d.points = pos

func update_points(delta) -> void:
	for i in range(pointCount):
		if i == 0:
			continue #pos[i] = rod_tip.position
		else:
			var velocity = (pos[i] - posPrev[i]) * dampening #bob_velo 
			posPrev[i] = pos[i]
			pos[i] += velocity + (gravity * delta)


func update_constraint() -> void:
	for i in range(pointCount):
		if i == pointCount - 1:
			return
		var distance = pos[i].distance_to(posPrev[i + 1])
		var difference = constrain - distance
		var percent = difference / distance
		var vec2 = pos[i + 1] - pos[i]
		
		# if first point
		if i == 0:
			if startPin:
				pos[i + 1] += vec2 * percent
			else:
				pos[i] -= vec2 * (percent / 2)
				pos[i + 1] += vec2 * (percent / 2)
		# if last point, skip because no more points after it
		elif i == pointCount - 1:
			pass
		else:
			if i + 1 == pointCount - 1 && endPin:
				pos[i] -= vec2 * percent
			else:
				pos[i] -= vec2 * (percent / 2)
				pos[i + 1] += vec2 * (percent / 2)

func power(power) -> void:
	cast_power = power

func bobbber_landed(bobL) -> void:
	has_landed = bobL

#func bob_velocity(velo) -> void:
	#bob_velo = velo

#func bob_land_pos(blp):
	#bob_lp = blp

#func rod_tip_update(pos):
	#pole_tip = pos

func set_rope_length(length : int):
	rope_length = length
