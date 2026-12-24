# spawn pet wolf
execute as @e[type=snowball, nbt={Item:{components: {"minecraft:item_name": "Pet Wolf"}}}] at @s run function bedwars:rotary_items/default_items/tick/pet_wolf_spawn

# explode
scoreboard players remove @e[tag=pet_wolf] spawn_cooldown 1
execute as @e[tag=pet_wolf, scores={spawn_cooldown=..0}] at @s run particle minecraft:poof ~ ~.25 ~ 0 0 0 .1 25 force @a
execute as @e[tag=pet_wolf, scores={spawn_cooldown=..0}] at @s run tp @s ~ ~-1000 ~
execute as @e[tag=pet_wolf, scores={spawn_cooldown=..0}] at @s run damage @s 9999 wither