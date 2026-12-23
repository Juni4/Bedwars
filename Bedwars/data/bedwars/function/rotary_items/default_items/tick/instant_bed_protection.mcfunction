# check for a bed in proximity
execute unless entity @e[tag=bed, distance=..7] run return run function bedwars:rotary_items/default_items/tick/instant_bed_prot_refund

execute at @e[tag=bed,sort=nearest,limit=1] run function bedwars:rotary_items/default_items/tick/instant_bed_prot_place

kill @s