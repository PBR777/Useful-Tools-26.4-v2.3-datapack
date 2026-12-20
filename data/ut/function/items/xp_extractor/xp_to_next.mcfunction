execute store result score @s counter9 run function ut:items/xp_extractor/get_level_xp {down:0}
execute store result score @s counter8 run xp query @s points
return run scoreboard players operation @s counter9 -= @s counter8
