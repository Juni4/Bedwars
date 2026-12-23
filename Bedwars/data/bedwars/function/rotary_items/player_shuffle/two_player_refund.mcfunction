# tell the player they cant do that
tellraw @p[tag=swap_target] [{"text": "You have to be standing on the ground in order to use the player swap.", "color": "red"}]
execute as @p[tag=swap_target] at @s run playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 1 0

# give back the item
give @p[tag=swap_target, gamemode=!creative] snowball[use_cooldown={seconds:30,cooldown_group:"player_shuffle"},item_model="minecraft:ender_eye",item_name="Player Swap",lore=["Swaps your position with a random player"]] 1

# clean up
tag @a remove swap_target
kill @s