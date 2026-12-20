scoreboard players operation @s counter2 += @s counter3
execute if score @s counter2 matches ..-1 run scoreboard players set @s counter2 2147483647

scoreboard players remove @s counter4 1
tag @s add update
