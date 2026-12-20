execute unless data block ~ ~ ~ Items[0] run return fail

# Get fuel
execute store result score @s value run data get block ~ ~ ~ Items[0].components."minecraft:custom_data".fuel.fuel2
scoreboard players operation @s counter4 += @s value
execute store result score @s counter3 run data get block ~ ~ ~ Items[0].components."minecraft:custom_data".fuel.fuel1

# counter5: xp1, counter6: xp2
scoreboard players set $i value 0
scoreboard players set @s counter5 0
scoreboard players set @s counter6 0
function ut:multi-blocks/xp_generator/_src/get_xp_loop

# Consume Item
execute store result score @s value run data get block ~ ~ ~ Items[0].count
execute store result block ~ ~ ~ Items[0].count int 1.0 run scoreboard players remove @s value 1
execute if score @s value matches ..0 run data remove block ~ ~ ~ Items[0]
return 1
