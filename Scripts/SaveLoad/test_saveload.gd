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

func new_map() -> void:
	map = MapResource.new()

func new_game() -> void:
	player_data = Data.new()

func save_game() -> void:
	save_files_contents()
	check_saved_game_folder()
	if save_files_in_directory.size() == 0:
		save_num = 1
	else:
		save_num = map_files_in_directory.size() + 1
	save_num_str = str(save_num)
	ResourceSaver.save(player_data, GAME_PATH + save_name + save_num_str + file_ext)

func save_map() -> void:
	map_files_contents()
	check_map_save_folder()
	if map_files_in_directory.size() == 0:
		map_num = 1
	else:
		map_num = map_files_in_directory.size() + 1
	map_num_str = str(map_num)
	ResourceSaver.save(map, MAP_PATH + map_name + map_num_str + file_ext)
	#print(ProjectSettings.globalize_path("user://"))

func load_map(file) -> Variant:
	if ResourceLoader.exists(MAP_PATH + "/" + file):
		map = ResourceLoader.load(MAP_PATH + "/" + file)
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

func check_saved_game_folder() -> void:
	var dir_exists = DirAccess.dir_exists_absolute(GAME_PATH)
	if !dir_exists:
		DirAccess.make_dir_absolute(GAME_PATH)

func save_files_contents() -> void:
	save_files_in_directory = []
	var dir = DirAccess.open(GAME_PATH)
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			map_files_in_directory.append(file_name)
			file_name = dir.get_next()
		dir.list_dir_end()
