extends Node
# Player original/random spawn
signal main_ready(spawn_loc)

# Cast state
signal casting(is_casting)

# Cast power bar
signal cast_power(power)

# Pole direction
signal pole_dir(dir)

# Current State
signal current_state(state)

# Bobber exists
signal bobber_ready(is_ready)

# Bobber Landed
signal bobber_landed(has_landed)

# player gposition
signal send_player_pos(data)

# reel complete
signal reel_complete(reel_bool)

# Rod tip location
signal rod_tip_pos(pos)

#If bobber should be followable by fish
signal can_follow_bobber(followable)

# To_mouse from line in air state to reel state
signal to_mouse_to_reelstate(to_mouse)

# Send sand tile data to shop spawner
signal sand_tiles(array : Array)

signal land_tiles(array : Array)

signal m_key_pressed()

signal inv_key_pressed()

signal ready_to_free_cardgame()


# Sushi Shop
signal player_near_sushi(val : bool)

signal bobber_near_sushi(val : bool)

signal sushi_shop_spawned()


# Tackleshop
# Player entered shop area
signal player_entered_shop_zone(value)

# Send shop id
signal pass_shop_identity(value)

signal shops_spawned()
