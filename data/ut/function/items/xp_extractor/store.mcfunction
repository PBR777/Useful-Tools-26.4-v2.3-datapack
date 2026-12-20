execute store result score @s counter3 run function ut:items/xp_extractor/xp_to_down
execute store result storage ut:temp b.value int 1.0 run scoreboard players get @s counter3
function ut:_api/give_xp with storage ut:temp b
data remove storage ut:temp b
scoreboard players operation @s counter7 -= @s counter3
