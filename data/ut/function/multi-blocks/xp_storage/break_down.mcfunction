execute as @e[type=item_display,distance=..48,tag=multi-block.xp_generator.main] at @s run function ut:multi-blocks/xp_generator/find_xp_storage

execute if score @s counter2 matches ..33554432 run return 0
execute as @p[tag=Miner] if entity @s[gamemode=creative] run return 1

scoreboard players operation @s counter4 = @s counter2
scoreboard players add @s counter4 134217732
execute if score @s counter4 matches ..0 run scoreboard players set @s counter4 2147483647

execute store result storage ut:temp g.count int 0.00000046566128752457979 run scoreboard players get @s counter4
execute store result storage ut:temp g.power int 0.00000005913898351562162 run scoreboard players get @s counter4
execute store result storage ut:temp g.particle int 0.0000004768371584251696 run scoreboard players get @s counter4


execute positioned ^ ^ ^-7 positioned ~-7 ~-7 ~-7 align xyz run function ut:multi-blocks/xp_storage/_src/damage with storage ut:temp g

scoreboard players set @s counter 0
execute store result storage ut:temp g.max int 0.01 run scoreboard players get @s counter2
execute store result score @s counter2 run function ut:multi-blocks/xp_storage/_src/random_score with storage ut:temp g

data remove storage ut:temp g
