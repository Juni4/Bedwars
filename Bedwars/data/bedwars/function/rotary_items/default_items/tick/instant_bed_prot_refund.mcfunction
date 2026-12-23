tellraw @p {"color": "red", text: "Can only be placed near a bed"}
give @p shulker_spawn_egg[entity_data={id:"minecraft:marker",Tags:["instant_bed_protection"]},item_name="Instant Bed Protection",lore=["Instantly places a simple protection arround the bed"],max_stack_size=1] 1
kill @s