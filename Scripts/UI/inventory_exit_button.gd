extends Button

@onready var button: Button = $"."
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"
@onready var control: Control = $".."




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if button.button_pressed == true:
		animation_player.play("TransOut")
		


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "TransOut":
		Global.inventory_open = false
		control.queue_free()
