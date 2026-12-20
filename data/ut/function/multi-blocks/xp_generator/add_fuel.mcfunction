# counter  -> efficiency
# counter2 -> fuel
# counter3 -> temp fuel energy
# counter4 -> temp fuel tick

# 将燃料效率推至燃料槽
execute if score @s counter4 matches 1.. run function ut:multi-blocks/xp_generator/_src/reduce_tick

# 当内部燃料储备用完时，从外部储备拉取
execute if score @s counter4 matches ..0 positioned ^ ^3 ^-2 run function ut:multi-blocks/xp_generator/input_fuel
