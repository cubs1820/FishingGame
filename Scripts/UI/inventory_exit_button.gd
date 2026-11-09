extends Button

@onready var button: Button = $"."
@onready var control: Control = $".."
@onready var animation_player: AnimationPlayer = $"../../../AnimationPlayer"
@onready var inventory: CanvasLayer = $"../../.."




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.inv_key_pressed.connect(_on_button_up)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass



func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "TransOut":
		Global.inventory_open = false
		inventory.queue_free()


func _on_button_up() -> void:
	animation_player.play("TransOut")
