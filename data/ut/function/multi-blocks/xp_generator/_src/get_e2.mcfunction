execute store result score @s value run data get entity @s item.components."minecraft:custom_data".xp_generator.efficiency
scoreboard players operation $result value += @s value
execute if score $result value matches ..-1 run scoreboard players set $result value 2147483647
