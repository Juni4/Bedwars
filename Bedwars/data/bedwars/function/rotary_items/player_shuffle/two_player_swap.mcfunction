# mark the closest person, as they likely threw the player swap
tag @p add swap_target

# check if the initiating player is on the ground
execute unless entity @a[tag=swap_target, nbt={OnGround:1b}] run return run function bedwars:rotary_items/player_shuffle/two_player_refund


# add another random player
tag @r[tag=!swap_target] add swap_target
tag @a[tag=swap_target] add swap_done

# swap the two
function bedwars:rotary_items/player_shuffle/swap_selected

execute as @a[tag=swap_done] at @s run playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 1 1
tag @a remove swap_done

# remove the snowball
kill @s