# counter  -> efficiency
# counter2 -> fuel
# counter3 -> temp fuel energy
# counter4 -> temp fuel tick

execute unless score @s counter matches 0 run function ut:multi-blocks/xp_generator/working

execute if entity @s[tag=update] run function ut:multi-blocks/xp_generator/_api/update_monitor
