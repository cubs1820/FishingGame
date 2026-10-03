extends Resource

class_name FishResource

@export_enum("Small", "Medium", "Large", "Giant", "Gargantuan") var size : int
@export_enum("Any", "Rooster Tail", "Spinner Bait", "Bread", "Worm") var bait : int
@export_enum("Weak", "Average", "Strong") var strength : int = 1
@export_enum("Shallow", "Medium", "Deep", "SM", "SMD", "MD") var depth : int
@export_enum("Slow:10", "Average:20", "Fast:40", "Very Fast:100") var speed : int
@export var sprite : Texture2D
@export_enum("BlackJack", "Texas Hold'em", "Slots", "Platformer", "War") var minigame : int = 4

var fish_caught : bool = false
var fish_type_array : Array = ["Bluefin Trevally", "Schoolmaster Snapper", "Lionfish"]


func send_fish_data(_size):
	var data = randomize_length_weight(size)
	return data

func randomize_length_weight(_size) -> Array:
	var fish_sizes : Array = []
	var weight : float
	var length : float
	var category : String
	match size:
		0:
			weight = randf_range(0.2, 1)
			length = randf_range(3.5, 12)
			category = "Small"
		1:
			weight = randf_range(1, 8.5)
			length = randf_range(10, 24)
			category = "Medium"
		2:
			weight = randf_range(10, 18)
			length = randf_range(18, 34)
			category = "Large"
		3:
			weight = randf_range(22, 40)
			length = randf_range(35, 60)
			category = "Giant"
		4:
			weight = randf_range(42, 300)
			length = randf_range(65, 96)
			category = "Gargantuan"
		5:
			weight = randf_range(500, 5000)
			length = randf_range(120, 500)
		_:
			push_error("Unknown fish size: %s" % size)
			return fish_sizes
	fish_sizes.append(snappedf(weight, .01))
	fish_sizes.append(snappedf(length, .01))
	fish_sizes.append(category)
	return fish_sizes

var fish_list : Dictionary = {
	"BluefinTrevally": {
		"Texture": load("res://Assets/Sprites/Fish/test_fish1.png")
	},
	"SchoolmasterSnapper": {
		"Texture": load("res://Assets/Sprites/Fish/test_fish2.png")
	},
	"Lionfish": {
		"Texture": load("res://Assets/Sprites/Fish/test_fish3.png")
	}
}

func pick_fish() -> String:
	var dict_size : int = fish_list.size()
	var random_key = fish_list.keys()[randi() % dict_size]
	#var random_fish = fish_list[random_key]
	return random_key
