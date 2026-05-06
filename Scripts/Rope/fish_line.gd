extends Node2D

class_name FishLine

@export var rope_length : float = 8
@export var constrain : float = 1 # distance between points
@export var gravity : Vector2 = Vector2(0, 9.8)
@export var dampening : float = 0.9
@export var startPin : bool = true
@export var endPin : bool = true

@onready var rod_tip: Marker2D = $"../Rod Tip"
@onready var line2d: Line2D = $Line2D
#@onready var bobber: RigidBody2D = $Bobber
#onready var bobSprite: Sprite2D = $Bobber/Sprite2D
@onready var pole: CharacterBody2D = $".."
@onready var bobber: RigidBody2D = $Bobber


var pos : PackedVector2Array
var posPrev : PackedVector2Array
var pointCount : int

var cast_power : float
var has_landed : bool = false
var bob_velo : Vector2
var distance_traveled : float
var bob_lp : Vector2


func _ready() -> void:
	SignalBus.cast_power.connect(power)
	SignalBus.bobber_landed.connect(bobbber_landed)
	SignalBus.bobber_position.connect(bob_velocity)
	SignalBus.bobber_land_position.connect(bob_land_pos)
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
		pos[i] = rod_tip.global_position + Vector2(constrain * i, 0)
		posPrev[i] = position + Vector2(constrain * i, 0)
	position = Vector2.ZERO

func _process(delta : float) -> void:
	pos[0] = rod_tip.position
	update_points(delta)
	#draw_line1()
	update_constraint()
	pos.set(pos.size() - 1, bobber.position)
	if has_landed == true:
		bobber.freeze = true
	#update_constraint()  can call again to tighten rope
	
	# send points to line2d for drawing
	line2d.points = pos

func update_points(delta) -> void:
	for i in range(pointCount):
		# if not first or last || first if not pinned || last if not pinned
		if (i != 0 && i != pointCount - 1) || (i == 0 && !startPin) || (i == pointCount - 1 && !endPin):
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

func bob_velocity(velo) -> void:
	bob_velo = velo

func bob_land_pos(blp):
	bob_lp = blp

func set_rope_length(length : int):
	rope_length = length

#func draw_line1() -> void:
	#var init_pos : Vector2 = rod_tip.global_position
	#var fin_pos : Vector2 = bobber.global_position 
	#var cast_dir : int
	#var step = 0.1
	#
	#if fin_pos.x > 0:
		#cast_dir = -1
	#else:
		#cast_dir = 1
	#
	#var init_point = init_pos - fin_pos
	#
	## Parabola
	#var a = pow(pow(init_point.x, 2) / init_point.y, -1)
	#distance_traveled = 0.0
	#
	##
	#var y = a * pow(distance_traveled, 2)
	#line2d.add_point(Vector2(distance_traveled, y) + fin_pos) #Vector2(distance_traveled, y) + fin_pos
	#
	#while (abs(distance_traveled) < abs(fin_pos.x - init_pos.x)):
		#distance_traveled += step * (cast_dir * -1)
		#
	#
