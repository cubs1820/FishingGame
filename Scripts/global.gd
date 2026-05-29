extends Node

var GRAVITY : float = 0.99

var casting_grav : float = 0.95

var bobber_scene = preload("res://Scenes/bobber.tscn")

var line_arr : PackedVector2Array = []

var fishline_pre = preload("res://Scenes/Rope/fish_line.tscn").instantiate()

var pole = preload("res://Scenes/pole.tscn").instantiate()

var pole2 = preload("res://Scenes/pole2.tscn").instantiate()

var player = preload("res://Scenes/player.tscn").instantiate()

var state_machine = preload("res://Scenes/state_machine.tscn").instantiate()
