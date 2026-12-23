# General purpose tick function
# Is in minecrafts tick tag

## Always active

# spawn everyone who left
function bedwars:setup/on_join

# clear area tick
execute if score run_clear data matches 1 as @e[tag=clear_from_tick] at @s run function bedwars:setup/clear_area_tick with storage bedwars:maps clear_data


# triggers
execute as @a[scores={start=1..}] store result score start_in data run scoreboard players get @s start
execute if entity @a[scores={reset=1..}] run function bedwars:reset


# run the main tick function if the game is running
execute if score is_running data matches 1 run return run function bedwars:game/tick

## Only active if the game is NOT running

# effects when not in game
effect give @a saturation 1 255 true
effect give @a regeneration 1 255 true

# quickly transport people in lobby back up
kill @a[x=-300,z=-300,y=0,dx=600,dy=64,dz=600,gamemode=!creative,gamemode=!spectator]

# run the trigger thing for toggling specator mode
function bedwars:game/spectator/trigger
# show the spectating message
function bedwars:game/spectator/show_message

# reset milk & trap immunity
scoreboard players set @a milk_drunk 0
scoreboard players set @a trap_immunity 0