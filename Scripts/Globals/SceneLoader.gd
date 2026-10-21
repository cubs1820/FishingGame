extends Node

var loading_screen_scene = preload("res://Scenes/UI/loading_screen.tscn")
var loading_screen = null
var target_scene_path : String = ""
var timer : float = 3.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var progress : Array = []
	var status = ResourceLoader.load_threaded_get_status(target_scene_path, progress)
	
	match status:
		ResourceLoader.THREAD_LOAD_LOADED:
			timer -= delta
			if timer <= 0:
				set_process(false)
				var scene = ResourceLoader.load_threaded_get(target_scene_path)
			
				get_tree().change_scene_to_packed(scene)
				if loading_screen:
					loading_screen.queue_free()
					loading_screen = null
		ResourceLoader.THREAD_LOAD_FAILED, ResourceLoader.THREAD_LOAD_INVALID_RESOURCE:
			set_process(false)
			printerr("Error: Failed to load scene: ", target_scene_path)

func load_scene_path(path : String) -> void:
	target_scene_path = path
	loading_screen = loading_screen_scene.instantiate()
	get_tree().root.add_child(loading_screen)
	await RenderingServer.frame_post_draw
	ResourceLoader.load_threaded_request(target_scene_path)
	set_process(true)
