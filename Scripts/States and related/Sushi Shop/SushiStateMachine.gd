extends Node

class_name SushiStateMachine

@export var initial_state : SushiState
var current_state : SushiState
var sushistates : Dictionary = {}

func _ready():
	# Register all child states
	for child in get_children():
		if child is FishState:
			sushistates[child.name.to_lower()] = child
			child.fish_state_machine = self
	
	if initial_state:
		change_state(initial_state.name.to_lower())

func _process(delta : float) -> void:
	if current_state:
		current_state.update(delta)
	

func _physics_process(delta: float) -> void:
	if current_state:
		current_state._physics_update(delta)

func _input(event: InputEvent) -> void:
	if current_state:
		current_state.handle_input(event)

func change_state(new_state_name : String) -> void:
	if current_state:
		current_state.exit()
	
	current_state = sushistates.get(new_state_name.to_lower())
	
	if current_state:
		current_state.enter()

#func check_state() -> void:
	#SignalBus.current_state.emit(current_state)
