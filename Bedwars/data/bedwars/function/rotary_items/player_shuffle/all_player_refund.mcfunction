# tell the player they cant do that
tellraw @p [{"text": "You have to be standing on the ground in order to use the player shuffler.", "color": "red"}]
execute as @p at @s run playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 1 0

# give back the item
give @p[gamemode=!creative] snowball[use_cooldown={seconds:30,cooldown_group:"player_shuffle"},item_model="minecraft:ender_eye",item_name="Player Shuffler",lore=["Makes EVERYONE randomly swap places with another person"]] 1

# clean up
kill @s