# check if the initiating player is on the ground
tag @p add swap_closest
execute unless entity @p[tag=swap_closest, nbt={OnGround:1b}] run return run function bedwars:rotary_items/player_shuffle/all_player_refund
tag @a remove swap_closest

# do it a couple of times
execute as @a run function bedwars:rotary_items/player_shuffle/swap_with_other
tag @a remove swap_done
execute as @a run function bedwars:rotary_items/player_shuffle/swap_with_other
tag @a remove swap_done
execute as @a run function bedwars:rotary_items/player_shuffle/swap_with_other
tag @a remove swap_done

execute as @a at @s run playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 1 1

kill @s