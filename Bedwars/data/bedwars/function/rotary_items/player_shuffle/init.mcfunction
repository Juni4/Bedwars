# register player shuffle

# for all players
function bedwars:rotary_items/api/register_all_teams {item:{\
    maxUses: 9999999,\
    xp: 0,\
    buy: {\
        id:"minecraft:emerald",\
        count: 6\
    },\
    sell: {\
        id: "minecraft:snowball",\
        count: 1,\
        components: {\
            "max_stack_size":1,\
            "item_name":"Player Shuffler",\
            "lore":[{"italic":false,"text":"Makes EVERYONE randomly swap places with another person"}],\
            "item_model":"minecraft:ender_eye",\
            "use_cooldown":{seconds:30, cooldown_group:"player_shuffle"}\
        }\
    }\
}}

# for two players
function bedwars:rotary_items/api/register_all_teams {item:{\
    maxUses: 9999999,\
    xp: 0,\
    buy: {\
        id:"minecraft:emerald",\
        count: 4\
    },\
    sell: {\
        id: "minecraft:snowball",\
        count: 1,\
        components: {\
            "max_stack_size":1,\
            "item_name":"Player Swap",\
            "lore":[{"italic":false,"text":"Swaps your position with a random player"}],\
            "item_model":"minecraft:ender_eye",\
            "use_cooldown":{seconds:30, cooldown_group:"player_shuffle"}\
        }\
    }\
}}