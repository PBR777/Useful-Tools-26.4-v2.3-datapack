# counter  -> efficiency
# counter2 -> fuel
# counter3 -> temp fuel energy
# counter4 -> temp fuel tick

tag @s remove update

execute store result storage ut:temp bar.process double 0.0000000004656612875245797 \
        store result storage ut:temp bar.text int 1.0 \
        run scoreboard players get @s counter2

execute store result storage ut:temp bar.tmpF int 1.0 run scoreboard players get @s counter3
execute store result storage ut:temp bar.tmpT int 1.0 run scoreboard players get @s counter4

execute on passengers run function ut:multi-blocks/xp_generator/_build/on_passengers
