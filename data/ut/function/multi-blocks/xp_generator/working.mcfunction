# counter  -> efficiency
# counter2 -> fuel
# counter3 -> temp fuel energy
# counter4 -> temp fuel tick

# 当燃料小于效率
execute if score @s counter2 < @s counter run function ut:multi-blocks/xp_generator/add_fuel
execute if score @s counter2 < @s counter run return 0

# 当燃料大于等于效率
scoreboard players operation @s counter2 -= @s counter

scoreboard players operation @n[tag=multi-block.xp_storage.main,distance=..48,type=item_display] counter += @s counter5
scoreboard players operation @n[tag=multi-block.xp_storage.main,distance=..48,type=item_display] counter2 += @s counter6
execute as @n[tag=multi-block.xp_storage.main,distance=..48,type=item_display] run function ut:multi-blocks/xp_storage/_api/add_xp {value: 0}
tag @s add update
