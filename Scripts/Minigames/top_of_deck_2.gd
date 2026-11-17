extends Control

@onready var player_card_slot: PanelContainer = $"PanelContainer/MarginContainer/Card slots/Player card slot"
@onready var fish_card_slot: PanelContainer = $"PanelContainer/MarginContainer/Card slots/Fish Card slot"
@onready var fish_draw_pile: PanelContainer = $"PanelContainer/MarginContainer/Card slots/Fish draw pile"
@onready var player_draw_pile: PanelContainer = $"PanelContainer/MarginContainer/Card slots/Player draw pile"
@onready var score : Label = $PanelContainer/MarginContainer/Control/Label

const card_template = preload("res://Scenes/Minigames/PlayingCards/PlayingCardTemplate.tscn")
const cardb = preload("res://Scenes/Minigames/PlayingCards/PlayingCardBackTemplate.tscn")

var cards : Array = ["Jack", "Queen", "King", "Ace"]
var suits : Array = ["Hearts", "Spades", "Clubs", "Diamonds"]

var player_card : String
var player_suit : String
var fish_card : String
var fish_suit : String
var player_pile
var played_pile

var pcard
var fcard
var tcard

var player_wins : int = 0
var fish_wins : int = 0

func _ready() -> void:
	var pcard_back = cardb.instantiate()
	var fcard_back = cardb.instantiate()
	player_draw_pile.add_child(pcard_back)
	fish_draw_pile.add_child(fcard_back)
	

func _process(_delta: float) -> void:
	player_pile = player_draw_pile.get_children()
	tcard = player_pile[0]
	if player_pile.size() < 2:
		player_pile.add_child(cardb.instantiate())
	
	played_pile = player_card_slot.get_children()
	
	score.text = str(player_wins) + "-" + str(fish_wins)
	if player_wins >= fish_wins + 2 || player_wins + 2 <= fish_wins:
		# put fish caught or fish escaped stuff here
		pass

func draw_cards() -> void:
	#if player_card_slot.get_child(0):
		#player_card_slot.get_child(0).queue_free()
	player_card = cards.pick_random()
	player_suit = suits.pick_random()
	
	fish_card = cards.pick_random()
	fish_suit = suits.pick_random()
	
	pcard = card_template.instantiate()
	fcard = card_template.instantiate()
	
	player_card_slot.add_child(pcard)
	fish_card_slot.add_child(fcard)
	
	pcard.card_constructor(player_card, player_suit)
	#played_pile = player_card_slot.get_children()
	fcard.card_constructor(fish_card, fish_suit)


func _on_draw_card_pressed() -> void:
	$AnimatedSprite2D.show()
	$AnimatedSprite2D.play("smack")
	var tween = get_tree().create_tween()
	tween.tween_property(tcard, "global_position", player_card_slot.global_position, 0.5)
	tween.tween_property(tcard, "scale", Vector2(0, 1), 0.2)
	draw_cards()
	tcard.queue_free()


func _on_animated_sprite_2d_animation_finished() -> void:
	$AnimatedSprite2D.hide()
