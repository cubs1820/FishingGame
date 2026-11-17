extends Control
class_name CardTemplate

@onready var card_type_top: Label = $"PanelContainer/MarginContainer/Card type top"
@onready var card_type_bot: Label = $"PanelContainer/MarginContainer/Type Bot/Card type bot"
@onready var center_image: TextureRect = $PanelContainer/MarginContainer/ImageControl/TextureRect
@onready var top_suit: TextureRect = $"PanelContainer/MarginContainer/Suit Top/TextureRect"
@onready var bot_suit: TextureRect = $"PanelContainer/MarginContainer/Suit Bot/TextureRect"


func _ready() -> void:
	pass # Replace with function body.

func card_constructor(card : String, suit : String) -> void:
	if card:
		match card:
			"King":
				card_type_top.text = "K"
				card_type_bot.text = "K"
				center_image.texture = load("res://Assets/Sprites/Cards/CardSquid.png")
				top_suit.texture = load("res://Assets/Sprites/Cards/" + suit + ".png")
				bot_suit.texture = load("res://Assets/Sprites/Cards/" + suit + ".png")
				if suit == "Heart" || suit == "Diamond":
					card_type_bot.label_settings.font_color = Color.RED
					card_type_top.label_settings.font_color = Color.RED
			"Queen":
				card_type_top.text = "Q"
				card_type_bot.text = "Q"
				center_image.texture = load("res://Assets/Sprites/Cards/CardShark.png")
				top_suit.texture = load("res://Assets/Sprites/Cards/" + suit + ".png")
				bot_suit.texture = load("res://Assets/Sprites/Cards/" + suit + ".png")
				if suit == "Heart" || suit == "Diamond":
					card_type_bot.label_settings.font_color = Color.RED
					card_type_top.label_settings.font_color = Color.RED
			"Jack":
				card_type_top.text = "J"
				card_type_bot.text = "J"
				center_image.texture = load("res://Assets/Sprites/Cards/CardShark.png")
				top_suit.texture = load("res://Assets/Sprites/Cards/" + suit + ".png")
				bot_suit.texture = load("res://Assets/Sprites/Cards/" + suit + ".png")
				if suit == "Heart" || suit == "Diamond":
					card_type_bot.label_settings.font_color = Color.RED
					card_type_top.label_settings.font_color = Color.RED
			"Ace":
				card_type_top.text = "A"
				card_type_bot.text = "A"
				center_image.texture = load("res://Assets/Sprites/Cards/CardManta.png")
				top_suit.texture = load("res://Assets/Sprites/Cards/" + suit + ".png")
				bot_suit.texture = load("res://Assets/Sprites/Cards/" + suit + ".png")
				if suit == "Heart" || suit == "Diamond":
					card_type_bot.label_settings.font_color = Color.RED
					card_type_top.label_settings.font_color = Color.RED
