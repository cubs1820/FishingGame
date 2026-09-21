extends Button

@onready var button: Button = $"."
@onready var test_shop: Control = $".."
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if button.button_pressed == true:
		
		animation_player.play("TransOut")
		


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "TransOut":
		Global.shopping = false
		get_tree().paused = false
		test_shop.queue_free()
