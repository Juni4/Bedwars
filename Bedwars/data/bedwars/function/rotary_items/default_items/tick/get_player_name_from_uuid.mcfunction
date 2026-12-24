# gets the player name of the uuid provided in bedwars:get_player_name.uuid

function bedwars:rotary_items/default_items/tick/get_player_name_macro_spawn_text_dispaly with storage bedwars:get_player_name
data modify storage bedwars:get_player_name name set from entity @e[tag=name_getter,limit=1,distance=..2] text.insertion
kill @e[tag=name_getter,limit=1,distance=..2]