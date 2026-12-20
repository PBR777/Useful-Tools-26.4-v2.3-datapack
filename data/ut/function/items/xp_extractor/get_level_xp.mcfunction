execute store result score @s counter2 run xp query @s levels
$scoreboard players remove @s counter2 $(down)
function ut:items/xp_extractor/lib/set_score_if
scoreboard players operation @s counter2 *= @s counter8
return run scoreboard players operation @s counter2 += @s counter4
