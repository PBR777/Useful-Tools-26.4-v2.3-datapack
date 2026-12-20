# counter3 -> Count of Xp Multiplier
# counter7 -> Base Experience
# counter8 -> Base Experience / 100
# counter9 -> Final Experience
# counter -> Multiplier of Base Experience
# counter4 -> Constant 4
# counter5 -> Constant 5
# counter9 = counter * counter8 = (counter * counter4 / counter5 + 1) * counter8

execute store result score @s counter3 if entity @e[tag=xp_multiplier.main,type=item_display,distance=..8]
scoreboard players set @s counter4 4
scoreboard players set @s counter5 5

scoreboard players operation @s counter = @s counter3
scoreboard players operation @s counter *= @s counter4
scoreboard players operation @s counter /= @s counter5
scoreboard players add @s counter 1
scoreboard players operation @s counter9 = @s counter8
scoreboard players operation @s counter9 *= @s counter

function ut:blocks/xp_collector/api/update_one

execute if score @s counter9 matches 0 run return run tag @s remove tick
tag @s add tick
