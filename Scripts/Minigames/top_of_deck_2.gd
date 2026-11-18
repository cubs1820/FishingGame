extends Control

@onready var player_card_slot: PanelContainer = $"PanelContainer/MarginContainer/Card slots/Player card slot"
@onready var fish_card_slot: PanelContainer = $"PanelContainer/MarginContainer/Card slots/Fish Card slot"
@onready var fish_draw_pile: PanelContainer = $"PanelContainer/MarginContainer/Card slots/Fish draw pile"
@onready var player_draw_pile: PanelContainer = $"PanelContainer/MarginContainer/Card slots/Player draw pile"
@onready var score : Label = $PanelContainer/MarginContainer/Control/Label

const card_template = preload("res://Scenes/Minigames/PlayingCards/PlayingCardTemplate.tscn")
const cardb = preload("res://Scenes/Minigames/PlayingCards/PlayingCardBackTemplate.tscn")
const fish_lost_popup = preload("res://Scenes/Minigames/PlayingCards/fish_lost_popup.tscn")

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
var winner : String

var hooked_fish : CharacterBody2D
var caught : bool = false

func _ready() -> void:
	var pcard_back = cardb.instantiate()
	var fcard_back = cardb.instantiate()
	player_draw_pile.add_child(pcard_back)
	fish_draw_pile.add_child(fcard_back)
	SignalBus.ready_to_free_cardgame.connect(lose_anim_finished)

func _process(_delta: float) -> void:
	player_pile = player_draw_pile.get_children()
	if player_pile.size() < 2:
		player_draw_pile.add_child(cardb.instantiate())
	
	
	score.text = str(player_wins) + "-" + str(fish_wins)
	if player_wins >= fish_wins + 2:
		winner = "Player"
	elif player_wins + 2 <= fish_wins:
		winner = "Fish"
		

func draw_cards() -> void:
	player_card = cards.pick_random()
	player_suit = suits.pick_random()
	
	fish_card = cards.pick_random()
	fish_suit = suits.pick_random()
	
	pcard = card_template.instantiate()
	fcard = card_template.instantiate()
	
	player_card_slot.add_child(pcard)
	fish_card_slot.add_child(fcard)
	
	pcard.card_constructor(player_card, player_suit)
	fcard.card_constructor(fish_card, fish_suit)
	
	
	match compare_values(player_card, player_suit, fish_card, fish_suit):
		"Player":
			player_wins += 1
		"Fish":
			fish_wins += 1
		"Tie":
			player_wins += 1
			fish_wins += 1

func compare_values(p_card, p_suit, f_card, f_suit) -> String:
	var pval : int = 0
	var fval : int = 0
	match p_card:
		"Jack":
			pval = 1
		"Queen":
			pval = 2
		"King":
			pval = 3
		"Ace":
			pval = 4
	match f_card:
		"Jack":
			fval = 1
		"Queen":
			fval = 2
		"King":
			fval = 3
		"Ace":
			fval = 4
	if pval == fval:
		match p_suit:
			"Spades":
				pval += 4
			"Hearts":
				pval += 3
			"Diamonds":
				pval += 2
			"Clubs":
				pval += 1
		match f_suit:
			"Spades":
				fval += 4
			"Hearts":
				fval += 3
			"Diamonds":
				fval += 2
			"Clubs":
				fval += 1
		if pval == fval:
			return "Tie"
		elif pval > fval:
			return "Player"
		else:
			return "Fish"
	elif pval > fval:
		return "Player"
	else:
		return "Fish"

func _on_draw_card_pressed() -> void:
	$"Fin smack".show()
	$"Fin smack".play("smack")
	
	$"Pegleg smack".show()
	$"Pegleg smack".play("pegleg")
	
	draw_cards()

func _on_animated_sprite_2d_animation_finished() -> void:
	$"Fin smack".hide()


func _on_pegleg_smack_animation_finished() -> void:
	$"Pegleg smack".hide()
	if winner == "Fish":
		self.add_child(fish_lost_popup.instantiate())
		caught = false
		FishSignals.fish_lost.emit()
	elif winner == "Player":
		caught = true
		FishSignals.fish_caught.emit(caught)
		if hooked_fish:
			hooked_fish.send_fish_info(true)
		self.queue_free()

func lose_anim_finished() -> void:
	self.queue_free()
