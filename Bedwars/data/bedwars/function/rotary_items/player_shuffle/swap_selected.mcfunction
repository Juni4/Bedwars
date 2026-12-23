# Swaps two players positions that
# have the tag `swap_target`

# create an armorstand at one of the player positions to mark where the where
tag @r[tag=swap_target] add swap_target_b
execute at @a[tag=swap_target_b] run summon armor_stand ~ ~ ~ {Invisible:1b, Invulnerable:1b, NoGravity:1b, Tags:["swap_target_armorstand"]}

# swap the players positions
tp @a[tag=swap_target_b] @p[tag=swap_target, tag=!swap_target_b]
tp @a[tag=swap_target, tag=!swap_target_b] @e[tag=swap_target_armorstand,limit=1]

# clean up
kill @e[tag=swap_target_armorstand]
tag @a remove swap_target_b
tag @a remove swap_target