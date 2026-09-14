extends Node2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var player_card_text: RichTextLabel = $"Sprite2D/Player Card"
@onready var opp_card_text: RichTextLabel = $"Sprite2D/Opp Card"
@onready var winner_output: RichTextLabel = $"Sprite2D/Winner output"

var hooked_fish : CharacterBody2D

var ready_to_be_played : bool = true
var jack_value : Array = ["Jack", 1]
var queen_value : Array = ["Queen", 2]
var king_value : Array = ["King", 3]
var ace_value : Array = ["Ace", 4]
var cards : Array[Array] = [jack_value, queen_value, king_value, ace_value]
var stacked_deck : Array[Array] = [ace_value]
var player_card : String
var player_card_value : int
var opp_card : String
var opp_card_value : int
var timer : float = 0.0
var caught : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite_2d.scale.x = get_viewport().size.x * .01
	sprite_2d.scale.y = get_viewport().size.y * .01
	caught = false
	#FishSignals.minigame_ready.connect(game_ready)
	draw_cards()
	#flip_cards()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer += delta
	if timer > 3:
		self.queue_free()
	if ready_to_be_played == true:
		flip_cards()

func draw_cards():
	var drawn_card = stacked_deck.pick_random()
	player_card = drawn_card[0]
	player_card_value = drawn_card[1]
	var opp_draw = cards.pick_random()
	opp_card = opp_draw[0]
	opp_card_value = opp_draw[1]
	player_card_text.text = player_card
	opp_card_text.text = opp_card

#func game_ready(value: bool) -> void:
	#ready_to_be_played = value
	#print(ready_to_be_played)


func flip_cards() -> void:
	ready_to_be_played = false
	if player_card_value > opp_card_value:
		winner_output.text = "You win!"
		caught = true
		FishSignals.fish_caught.emit(caught)
		#print("fish_caught emitted")
		if hooked_fish:
			hooked_fish.send_fish_info(true)
	elif opp_card_value > player_card_value:
		winner_output.text = "You lost to a fish!"
		var fish_escaped : bool = true
		caught = false
		FishSignals.fish_lost.emit(fish_escaped)
		fish_escaped = false
	elif player_card_value == opp_card_value:
		winner_output.text = "Tie"
		caught = false
		FishSignals.game_tied.emit("Tie")
	
