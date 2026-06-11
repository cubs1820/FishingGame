extends Resource

class_name FishResource

@export_enum("Small", "Medium", "Large", "Giant", "Gargantuan") var size : int
@export_enum("Any", "Rooster Tail", "Spinner Bait", "Bread", "Worm") var bait : int
@export_enum("Weak", "Average", "Strong") var strength : int = 1
@export_enum("Shallow", "Medium", "Deep", "SM", "SMD", "MD") var depth : int
@export_enum("Slow:10", "Average:20", "Fast:40", "Very Fast:100") var speed : int
@export var sprite : Texture2D
@export_enum("BlackJack", "Texas Hold'em", "Slots", "Platformer", "Coinflip") var minigame : int = 4
