# Function that toggles spactating mode for the current executing player

# reset trigger
scoreboard players reset @s spectate

# show that spectating is disabled for the player
execute if score @s is_spectating matches 1.. run title @a[scores={is_spectating=1..}] actionbar {"text":"you are no longer spectating","color":"gray"}
# disable spectating
execute if score @s is_spectating matches 1.. run return run scoreboard players set @s is_spectating 0

# if it wasnt disabled, enable it
scoreboard players set @s is_spectating 1