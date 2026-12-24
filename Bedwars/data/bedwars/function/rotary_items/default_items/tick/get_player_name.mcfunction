# gets the player name of the executing player


data modify storage bedwars:get_player_name uuid set from entity @s UUID
function bedwars:rotary_items/default_items/tick/get_player_name_from_uuid