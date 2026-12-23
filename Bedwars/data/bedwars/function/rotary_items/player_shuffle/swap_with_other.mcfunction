# make sure the playaer has not been swapped before
execute if entity @s[tag=swap_done] run return fail
tag @s add swap_done
tag @s add swap_target

# choose random other player
tag @r[tag=!swap_target, tag=!swap_done] add swap_target
tag @a[tag=swap_target, tag=!swap_done] add swap_done

# swap the two
function bedwars:rotary_items/player_shuffle/swap_selected