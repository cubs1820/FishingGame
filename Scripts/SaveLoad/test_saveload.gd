extends Node

const abs_path_win : String = "%APPDATA%/Godot/app_userdata/Fishing/map_files"
const abs_path_mac : String = "~/Library/Application Support/Godot/app_userdata/Fishing/map_files"
const abs_path_lin : String = "~/.local/share/godot/app_userdata/Fishing/map_files"
var os : String = OS.get_name()

# Game
var player_data : Data
const GAME_PATH : String = "user://save_files"
var save_name : String = "/save"
var save_num : int
var save_num_str : String
var save_files_in_directory : Array = []

# Map
var map : MapResource
const MAP_PATH : String = "user://map_files"
var map_name : String = "/map"
var map_num : int
var map_num_str : String
var file_ext : String = ".res"
var map_files_in_directory : Array = []
var new_map_path : String

func new_map() -> void:
	map = MapResource.new()
	#player_data = Data.new()
	#map.game_data = player_data

func new_game(chosen_map) -> void:
	var loaded_map = load_map(chosen_map)
	for x in loaded_map.map_array[0].size():
		var row : Array = []
		for y in loaded_map.map_array[x].size():
			row.append(loaded_map.map_array[x][y])
		map.map_array.append(row)
	print("On new game func:", map.map_path)

func continue_game(chosen_map) -> void:
	map = chosen_map
	#SignalBus.send_map_to_main.emit(map.map_array)

func save_game1() -> void:
	print(map.map_path)
	
	#map.take_over_path(map.map_path)
	if ResourceSaver.save(map, map.map_path, ResourceSaver.FLAG_CHANGE_PATH):
		print(ResourceSaver.save(map, map.map_path, ResourceSaver.FLAG_CHANGE_PATH))
		print("resource saver ran")

func save_map() -> void:
	map_files_contents()
	check_map_save_folder()
	if map_files_in_directory.size() == 0:
		map_num = 1
	else:
		map_num = map_files_in_directory.size() + 1
	map_num_str = str(map_num)
	map.map_path = MAP_PATH + map_name + map_num_str + file_ext
	ResourceSaver.save(map, map.map_path)
	print(map.map_path)
	#print(ProjectSettings.globalize_path("user://"))

func load_map(file_name) -> Variant:
	new_map_path = file_name
	print(new_map_path)
	if ResourceLoader.exists(new_map_path):
		map = ResourceLoader.load(new_map_path)
		return map
	else:
		print(error_string(ERR_FILE_BAD_PATH))
		return null

func map_files_contents() -> void:
	map_files_in_directory = []
	var dir = DirAccess.open(MAP_PATH)
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			map_files_in_directory.append(file_name)
			file_name = dir.get_next()
		dir.list_dir_end()

func check_map_save_folder() -> void:
	var dir_exists = DirAccess.dir_exists_absolute(MAP_PATH)
	if !dir_exists:
		DirAccess.make_dir_absolute(MAP_PATH)
