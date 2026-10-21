extends Node

var loading_screen_scene = preload("res://Scenes/UI/loading_screen.tscn")
var loading_screen = null
var target_scene_path : String = ""
var timer : float = 3.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var progress : Array = []
	var status = ResourceLoader.load_threaded_get_status(target_scene_path, progress)
	
	match status:
		ResourceLoader.THREAD_LOAD_LOADED:
			set_process(false)
			start_loaded_scene()
		#_:
			#printerr("resource load failed")

func load_scene_path(path : String) -> void:
	target_scene_path = path
	
	loading_screen = loading_screen_scene.instantiate()
	get_tree().root.add_child(loading_screen)
	
	#await RenderingServer.frame_post_draw
	ResourceLoader.load_threaded_request(target_scene_path)
	set_process(true)

func start_loaded_scene() -> void:
	var loaded_scene = ResourceLoader.load_threaded_get(target_scene_path)
	var instance = loaded_scene.instantiate()
	
	var current_scene = get_tree().current_scene
	if current_scene:
		current_scene.queue_free()
	
	get_tree().root.add_child(instance)
	get_tree().current_scene = instance
	
	if instance.has_method("start_generation"):
		await instance.start_generation()
	if loading_screen:
		loading_screen.queue_free()
		loading_screen = null
