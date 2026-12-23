kill @e[tag=glowing_eyes, distance=..1.5]
function bedwars_extras:animatronics/assign_pose
execute if score #rand animatronics_data matches ..25 at @e[tag=animatronic_path_node_red_l1, limit=1] unless entity @e[tag=animatronic, distance=..1] run function bedwars_extras:animatronics/glowing_eyes
execute if score #rand animatronics_data matches 26..50 at @e[tag=animatronic_path_node_yellow_l1, limit=1] unless entity @e[tag=animatronic, distance=..1] run function bedwars_extras:animatronics/glowing_eyes
execute if score #rand animatronics_data matches 51..75 at @e[tag=animatronic_path_node_lime_l1, limit=1] unless entity @e[tag=animatronic, distance=..1] run function bedwars_extras:animatronics/glowing_eyes
execute if score #rand animatronics_data matches 76.. at @e[tag=animatronic_path_node_blue_l1, limit=1] unless entity @e[tag=animatronic, distance=..1] run function bedwars_extras:animatronics/glowing_eyes
function bedwars_extras:animatronics/movement_extras

execute if score #rand animatronics_data matches ..25 at @e[tag=animatronic_path_node_red_l1, limit=1] unless entity @e[tag=animatronic, distance=..1] run tp @s ~ ~ ~ facing entity @p[gamemode=!spectator, gamemode=!creative]
execute if score #rand animatronics_data matches 26..50 at @e[tag=animatronic_path_node_yellow_l1, limit=1] unless entity @e[tag=animatronic, distance=..1] run tp @s ~ ~ ~ facing entity @p[gamemode=!spectator, gamemode=!creative]
execute if score #rand animatronics_data matches 51..75 at @e[tag=animatronic_path_node_lime_l1, limit=1] unless entity @e[tag=animatronic, distance=..1] run tp @s ~ ~ ~ facing entity @p[gamemode=!spectator, gamemode=!creative]
execute if score #rand animatronics_data matches 76.. at @e[tag=animatronic_path_node_blue_l1, limit=1] unless entity @e[tag=animatronic, distance=..1] run tp @s ~ ~ ~ facing entity @p[gamemode=!spectator, gamemode=!creative]