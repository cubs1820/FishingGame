extends Node


var player_stats : Data
var map : MapResource
const PATH : String = "user://map_files"
var map_name : String = "/map_save"
var map_num : int
var map_num_str : String
var map_file_ext : String = ".res"
var map_files_in_directory : Array = []

func new_map() -> void:
	map = MapResource.new()

func save_map() -> void:
	map_num = map_files_in_directory.size() + 1
	map_num_str = str(map_num)
	ResourceSaver.save(map, PATH + map_name + map_num_str + map_file_ext)
	print(ProjectSettings.globalize_path("user://"))

func load_map() -> void:
	if ResourceLoader.exists(PATH + map_name + map_num_str + map_file_ext):
		map = ResourceLoader.load(PATH + map_name + map_num_str + map_file_ext)

func map_files_contents() -> void:
	var dir = DirAccess.open(PATH)
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if dir.current_is_dir():
				print("Found directory: " + file_name)
			else:
				map_files_in_directory.append(file_name)
				#print(map_files_in_directory)
			file_name = dir.get_next()
