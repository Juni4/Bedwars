# give @p sheep_spawn_egg[entity_data={id:"minecraft:sheep",Tags:["explosive_sheep_init"]}] 1

# find all explosive sheep that need initialization
execute as @e[tag=explosive_sheep_init] run scoreboard players set @s spawn_cooldown 119
execute as @e[tag=explosive_sheep_init] run effect give @s resistance infinite 255 true
tag @e[tag=explosive_sheep_init] add explosive_sheep
tag @e remove explosive_sheep_init

# explode
scoreboard players remove @e[tag=explosive_sheep] spawn_cooldown 1
execute as @e[tag=explosive_sheep] store result score @s spawn_cooldown_display run scoreboard players get @s spawn_cooldown
execute as @e[tag=explosive_sheep] run scoreboard players operation @s spawn_cooldown_display *= 10 data
execute as @e[tag=explosive_sheep] run scoreboard players operation @s spawn_cooldown_display /= tps data
execute as @e[tag=explosive_sheep] run function bedwars:rotary_items/default_items/tick/set_name
execute as @e[tag=explosive_sheep, scores={spawn_cooldown=..0}] at @s run summon tnt ~ ~ ~ {fuse:0}
execute as @e[tag=explosive_sheep, scores={spawn_cooldown=..0}] at @s run kill @s