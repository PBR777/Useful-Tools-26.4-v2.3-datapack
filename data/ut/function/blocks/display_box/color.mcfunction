execute store result score @s counter6 run data get entity @s item.components."minecraft:custom_data".color
scoreboard players add @s counter6 1
execute if score @s counter6 matches 16.. run scoreboard players set @s counter6 0
execute store result storage ut:temp g.index int 1.0 run scoreboard players get @s counter6
function ut:blocks/display_box/set_color with storage ut:temp g
data remove storage ut:temp g

return run scoreboard players get @s counter6