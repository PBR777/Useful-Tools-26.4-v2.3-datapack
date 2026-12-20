execute store success score @s counter as @n[type=item_display,tag=block.main,dx=0] at @s run function ut:blocks/destroy with entity @s item.components."minecraft:custom_data"
execute if score @s counter matches 0 run return fail
execute if block ~ ~ ~ barrier[waterlogged=true] run setblock ~ ~ ~ water
execute if block ~ ~ ~ barrier[waterlogged=false] run setblock ~ ~ ~ air
