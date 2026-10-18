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
	map_files_contents()
	if map_files_in_directory.size() == 0:
		map_num = 1
	else:
		map_num = map_files_in_directory.size() + 1
	map_num_str = str(map_num)
	ResourceSaver.save(map, PATH + map_name + map_num_str + map_file_ext)
	#print(ProjectSettings.globalize_path("user://"))

func load_map(file) -> Variant:
	if ResourceLoader.exists(PATH + "/" + file):
		map = ResourceLoader.load(PATH + "/" + file)
		return map
	else:
		print(error_string(ERR_FILE_BAD_PATH))
		return null

func map_files_contents() -> void:
	map_files_in_directory = []
	var dir = DirAccess.open(PATH)
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			map_files_in_directory.append(file_name)
			file_name = dir.get_next()
		dir.list_dir_end()
