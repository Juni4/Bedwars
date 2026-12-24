# spawn wolf and assign owner
summon wolf ~ ~-1 ~ {Tags:["pet_wolf_init", "pet_wolf"], CustomName:["Player",{text:"'s Pet Wolf", color:"white"}]}
data modify entity @e[type=wolf,tag=pet_wolf_init,distance=..2,limit=1] Owner set from entity @p UUID
# get player name
data modify storage bedwars:get_player_name uuid set from entity @p UUID
function bedwars:rotary_items/default_items/tick/get_player_name_from_uuid
# save player name in wolf name
data modify entity @e[type=wolf,tag=pet_wolf_init,distance=..2,limit=1] CustomName.text set from storage bedwars:get_player_name name

# the wolf only stays for 5 minutes (6000 ticks)
execute as @e[type=wolf,tag=pet_wolf_init,distance=..2,limit=1] run scoreboard players set @s spawn_cooldown 6000

tag @e[type=wolf,tag=pet_wolf_init,distance=..2,limit=1] remove pet_wolf_init
# remove the snow ball
kill @s