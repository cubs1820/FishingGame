extends Resource

static var curve : Curve


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

static func get_weight() -> Array:
	var rand_length : float = snappedf(randf_range(curve.min_domain, curve.max_domain), 0.01)
	var weight_based_on_length = snappedf(curve.sample(rand_length), 0.01)
	var size : Array = [rand_length, weight_based_on_length]
	return size

static func set_curve(path) -> void:
	curve = path
