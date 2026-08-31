extends Node

# Connects to test minigame scene to tell it to run
signal minigame_ready(value)

# Sent when a fish is hooked and minigame won
signal fish_caught(value)

# Sent when player loses minigame and fish escapes
signal fish_lost(value)

# Send fish resource data
signal fish_info(fish_info)

# Emitted when minigame is tied
signal game_tied(value)
