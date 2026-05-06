extends Node2D

@export var StaticRopeEnd: bool = false
@export var intervalScaleFactor: float = 0.03

@onready var RopeSegmentPackedScene: PackedScene = preload("res://Scenes/Rope/rope_segment.tscn")
var RopeStart
var RopeEnd
var RopeStartPinJoint: PinJoint2D
var RopeEndPinJoint: PinJoint2D
var RopePointsLine2D: Array
var Line2DNode: Line2D

var RopeSegments: Array = []

func _ready():
	RopePointsLine2D = []
	#RopeSegmentPackedScene = load("res://Rope/rope_segment.tscn")
	Line2DNode = $Line2D
	RopeStart = $RopeStart
	RopeEnd = $"../Rod Tip"
	
	#RopeStart.Rope = self
	#RopeEnd.Rope = self
	
	RopeStartPinJoint = $RopeStart/PinJoint2D
	RopeEndPinJoint = $RopeEnd/PinJoint2D
	
	spawn_rope()

func spawn_rope():
	var rope_start_pos: Vector2 = RopeStartPinJoint.global_position
	var rope_end_pos: Vector2 = RopeEndPinJoint.global_position
	
	var dist: float = rope_start_pos.distance_to(rope_end_pos)
	
	var base_interval: float = 10.0
	var interval: float = base_interval + (dist * intervalScaleFactor)
	
	var direction: Vector2 = (rope_end_pos - rope_start_pos).normalized()
	var num_segments: int = int(ceil(dist / interval))
	var rotation_angle: float = direction.angle() - PI / 2
	
	RopeStart.IndexInArray = 0
	
	var current_pos: Vector2 = rope_start_pos
	var latest_segment = RopeStart
	
	RopeSegments.clear()
	RopeSegments.append(latest_segment)
	
	for i in num_segments:
		current_pos += direction * interval
		
		latest_segment = add_rope_segment(latest_segment, i + 1, rotation_angle, current_pos)
		RopeSegments.append(latest_segment)
		
		var joint_pos: Vector2 = latest_segment.get_node("PinJoint2D").global_position
		
		if joint_pos.distance_to(rope_end_pos) < interval:
			break
	
	connect_rope_parts(RopeEnd, latest_segment)
	RopeEnd.rotation = rotation_angle
	RopeSegments.append(RopeEnd)
	
	if StaticRopeEnd:
		RopeEnd.freeze = true
	
	RopeEnd.IndexInArray = num_segments

func connect_rope_parts(a, b):
	var pin_joint: PinJoint2D = a.get_node("$RopeEnd/PinJoint2D")
	pin_joint.node_a = a.get_path()
	pin_joint.node_b = b.get_path()

func add_rope_segment(previous_segment, id: int, rotation_angle: float, position: Vector2):
	var pin_joint: PinJoint2D = previous_segment.get_node("PinJoint2D")
	
	var segment = RopeSegmentPackedScene.instantiate()
	segment.global_position = position
	segment.rotation = rotation_angle
	segment.Rope = self
	segment.IndexInArray = id
	
	add_child(segment)
	
	pin_joint.node_a = previous_segment.get_path()
	pin_joint.node_b = segment.get_path()
	pin_joint.bias = 0.99
	pin_joint.softness = 0.003
	
	return segment

func update_line2d_rope():
	RopePointsLine2D.clear()
	RopePointsLine2D.append(RopeStartPinJoint.global_position)
	
	for segment in RopeSegments:
		RopePointsLine2D.append(segment.global_position)
	
	RopePointsLine2D.append(RopeEndPinJoint.global_position)
	Line2DNode.points = RopePointsLine2D

func _process(delta):
	update_line2d_rope()
