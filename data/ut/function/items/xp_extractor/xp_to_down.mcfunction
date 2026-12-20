execute store result score @s counter9 run xp query @s points
scoreboard players set @s counter5 0
execute unless score @s counter9 matches 0 run return run scoreboard players operation @s counter5 -= @s counter9
execute store result score @s counter4 run xp query @s levels
execute if score @s counter4 matches 0 run return 0
execute store result score @s counter9 run function ut:items/xp_extractor/get_level_xp {down:1}
return run scoreboard players operation @s counter5 -= @s counter9
